#!/usr/bin/env bash
# Wallpaper theme selector for Noctalia (SUPER+CTRL+SHIFT+SPACE).
#
# Lists the theme folders in ~/Pictures/Wallpapers in Noctalia's own launcher
# (`noctalia dmenu`), so the whole flow is keyboard-only: type to filter,
# arrows to move, Enter to pick, Escape to cancel. The chosen folder becomes
# Noctalia's wallpaper.directory (persisted to settings.toml, same as the
# Settings GUI), and a random wallpaper from it is applied right away.
#
# Usage:
#   noctalia-wallpaper-theme.sh                 open the picker
#   noctalia-wallpaper-theme.sh "Sakura Mochi"  switch directly, no picker
#   NOCTALIA_WALLPAPER_ROOT=/other/dir noctalia-wallpaper-theme.sh
set -euo pipefail

root="${NOCTALIA_WALLPAPER_ROOT:-$HOME/Pictures/Wallpapers}"
root="${root%/}"
marker="● "

notify() { noctalia msg notification-show "Wallpaper theme" "$1" >/dev/null 2>&1 || true; }

# A second key press while the picker is open closes it instead of opening another
exec 9>"${XDG_RUNTIME_DIR:-/tmp}/noctalia-wallpaper-theme.lock"
if ! flock -n 9; then
	noctalia msg panel-close >/dev/null 2>&1 || true
	exit 0
fi

if [[ ! -d "$root" ]]; then
	notify "Wallpaper folder not found: $root"
	exit 1
fi

# Current directory, as Noctalia reports it ('...' TOML literal string)
current="$(noctalia msg config-get wallpaper.directory 2>/dev/null || true)"
current="${current#\'}"
current="${current%\'}"
current="${current%/}"

if [[ $# -gt 0 ]]; then
	choice="$1"
else
	mapfile -t themes < <(find "$root" -mindepth 1 -maxdepth 1 -type d ! -name '.*' -printf '%f\n' | sort -f)
	if [[ ${#themes[@]} -eq 0 ]]; then
		notify "No theme folders in $root"
		exit 1
	fi

	# Current theme first, marked; the rest alphabetical
	items=()
	for t in "${themes[@]}"; do
		[[ "$root/$t" == "$current" ]] && items=("$marker$t" "${items[@]}") || items+=("$t")
	done

	choice="$(printf '%s\n' "${items[@]}" | noctalia dmenu -p "Wallpaper theme")" || exit 0
	choice="${choice#"$marker"}"
fi

[[ -z "$choice" ]] && exit 0

# Accept a folder name under $root or a full path
if [[ "$choice" == /* ]]; then dir="${choice%/}"; else dir="$root/$choice"; fi
if [[ ! -d "$dir" ]]; then
	notify "Not a folder: $dir"
	exit 1
fi

# TOML basic string: escape backslashes and double quotes
value="${dir//\\/\\\\}"
value="\"${value//\"/\\\"}\""

noctalia msg config-set wallpaper.directory "$value" >/dev/null
noctalia msg wallpaper-random >/dev/null
notify "$(basename "$dir")"
