#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_SRC="${SCRIPT_DIR}/wezterm.lua"
CONFIG_DIR="${HOME}/.config/wezterm"
CONFIG_DEST="${CONFIG_DIR}/wezterm.lua"

if [[ ! -f "${CONFIG_SRC}" ]]; then
  echo "Error: config not found: ${CONFIG_SRC}" >&2
  exit 1
fi

mkdir -p "${CONFIG_DIR}"

if [[ -e "${CONFIG_DEST}" && ! -L "${CONFIG_DEST}" ]]; then
  echo "Backing up existing ${CONFIG_DEST} to ${CONFIG_DEST}.bak"
  mv "${CONFIG_DEST}" "${CONFIG_DEST}.bak"
fi

ln -sf "${CONFIG_SRC}" "${CONFIG_DEST}"
echo "Linked WezTerm config: ${CONFIG_DEST} → ${CONFIG_SRC}"

# WezTerm 20240203 Flatpak crashes on Wayland with scale_factor=2 (odd-height
# buffer rejected by compositor). Force XWayland via a user Flatpak env override.
if command -v flatpak >/dev/null 2>&1 && flatpak list --app 2>/dev/null | grep -q org.wezfurlong.wezterm; then
  flatpak override --user --env=WAYLAND_DISPLAY="" org.wezfurlong.wezterm
  echo "Applied Flatpak env override: WAYLAND_DISPLAY= (forces XWayland)"
fi
