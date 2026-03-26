#!/usr/bin/env bash
set -euo pipefail

CONFIG="${PAPERCLIP_CONFIG:-/paperclip/instances/default/config.json}"

if [ ! -f "$CONFIG" ]; then
  echo "[paperclip] No config found – running onboard..."
  node --import ./cli/node_modules/tsx/dist/loader.mjs cli/src/index.ts onboard --yes
fi

exec node --import ./server/node_modules/tsx/dist/loader.mjs server/dist/index.js "$@"
