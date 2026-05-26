#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_SRC="${SCRIPT_DIR}/config"
CONFIG_DIR="${HOME}/.config/ghostty"
CONFIG_DEST="${CONFIG_DIR}/config"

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
echo "Linked Ghostty config: ${CONFIG_DEST} → ${CONFIG_SRC}"
