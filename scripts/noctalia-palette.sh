#!/usr/bin/env bash
# Palette source selector for Noctalia.
#
#   SUPER+CTRL+SHIFT+P  noctalia-palette.sh builtin
#   SUPER+CTRL+ALT+P    noctalia-palette.sh community
#   SUPER+ALT+P         noctalia-palette.sh wallpaper
#
# Lists the palettes of one source in Noctalia's own launcher (`noctalia dmenu`):
# type to filter, arrows to move, Enter to apply, Escape to cancel. The current
# palette of that source is listed first, marked with ●. Picking switches the
# palette source and selection together via `noctalia msg color-scheme-set`,
# which persists to settings.toml like the Settings GUI.
#
# Usage:
#   noctalia-palette.sh <builtin|community|wallpaper>           open the picker
#   noctalia-palette.sh <builtin|community|wallpaper> <name>    apply directly
set -euo pipefail

source_kind="${1:-}"
marker="● "
state_dir="${XDG_STATE_HOME:-$HOME/.local/state}/noctalia"

notify() { noctalia msg notification-show "Palette" "$1" >/dev/null 2>&1 || true; }

# Strip the '...' quoting `noctalia msg config-get` puts around strings
config_get() {
	local v
	v="$(noctalia msg config-get "$1" 2>/dev/null || true)"
	v="${v#\'}"
	printf '%s' "${v%\'}"
}

# Wallpaper generator schemes: id -> label shown in the picker
declare -A scheme_label=(
	[m3-content]="M3 Content" [m3-tonal-spot]="M3 Tonal Spot" [m3-fruit-salad]="M3 Fruit Salad"
	[m3-rainbow]="M3 Rainbow" [m3-monochrome]="M3 Monochrome" [vibrant]="Vibrant"
	[faithful]="Faithful" [soft]="Soft" [dysfunctional]="Dysfunctional" [muted]="Muted"
)
scheme_order=(m3-content m3-tonal-spot m3-fruit-salad m3-rainbow m3-monochrome vibrant faithful soft dysfunctional muted)

case "$source_kind" in
builtin)
	title="Built-in palette"
	current="$(config_get theme.builtin)"
	# Compiled into Noctalia; not exposed over IPC
	names=(Noctalia Catppuccin Dracula Eldritch Gruvbox Kanagawa Nord "Rosé Pine" Tokyo-Night)
	;;
community)
	title="Community palette"
	current="$(config_get theme.community_palette)"
	catalog="$state_dir/community-palettes/.catalog/palettes.json"
	if [[ -f "$catalog" ]]; then
		# Full catalog Noctalia caches from api.noctalia.dev; uncached palettes download on first use
		mapfile -t names < <(python3 -I -c 'import json,sys; [print(p["name"]) for p in json.load(open(sys.argv[1]))]' "$catalog")
	else
		# No catalog yet (open the community list in Settings once): fall back to downloaded palettes
		mapfile -t names < <(find "$state_dir/community-palettes" -maxdepth 1 -name '*.json' -printf '%f\n' |
			sed 's/\.json$//' | python3 -I -c 'import sys,urllib.parse; [print(urllib.parse.unquote(l.rstrip("\n"))) for l in sys.stdin]' | sort -f)
	fi
	;;
wallpaper)
	title="Wallpaper scheme"
	current="${scheme_label[$(config_get theme.wallpaper_scheme)]:-}"
	names=()
	for id in "${scheme_order[@]}"; do names+=("${scheme_label[$id]}"); done
	;;
*)
	echo "usage: ${0##*/} <builtin|community|wallpaper> [name]" >&2
	exit 2
	;;
esac

if [[ $# -ge 2 ]]; then
	choice="$2"
else
	# One picker at a time: a second key press closes the open one
	exec 9>"${XDG_RUNTIME_DIR:-/tmp}/noctalia-palette.lock"
	if ! flock -n 9; then
		noctalia msg panel-close >/dev/null 2>&1 || true
		exit 0
	fi

	if [[ ${#names[@]} -eq 0 ]]; then
		notify "No $source_kind palettes found"
		exit 1
	fi

	items=()
	for n in "${names[@]}"; do
		[[ "$n" == "$current" ]] && items=("$marker$n" "${items[@]}") || items+=("$n")
	done

	choice="$(printf '%s\n' "${items[@]}" | noctalia dmenu -p "$title")" || exit 0
	choice="${choice#"$marker"}"
fi

[[ -z "$choice" ]] && exit 0

# Wallpaper schemes are set by id; accept either the label or the id
name="$choice"
if [[ "$source_kind" == wallpaper ]]; then
	for id in "${scheme_order[@]}"; do
		[[ "$choice" == "${scheme_label[$id]}" ]] && name="$id"
	done
fi

if noctalia msg color-scheme-set "$source_kind" "$name" >/dev/null; then
	notify "$title: $choice"
else
	notify "Could not apply $title '$choice'"
	exit 1
fi
