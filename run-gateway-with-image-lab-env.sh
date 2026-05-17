#!/usr/bin/env bash
set -euo pipefail

PRIMARY_IMAGE_LAB_ENV="/Volumes/EPVault/stateful-echo/.private/hairdown/env/image-lab.env"
FALLBACK_IMAGE_LAB_ENV="/Users/carlsapp/.hermes/private/image-lab.env"

if [[ -f "$PRIMARY_IMAGE_LAB_ENV" ]] && head -c 0 "$PRIMARY_IMAGE_LAB_ENV" >/dev/null 2>&1; then
  # shellcheck disable=SC1090
  source "$PRIMARY_IMAGE_LAB_ENV"
elif [[ -f "$FALLBACK_IMAGE_LAB_ENV" ]]; then
  # shellcheck disable=SC1090
  source "$FALLBACK_IMAGE_LAB_ENV"
fi

export HERMES_HOME="/Users/carlsapp/.hermes"
export VIRTUAL_ENV="/Users/carlsapp/.hermes/hermes-agent/venv"
export PATH="/Users/carlsapp/.hermes/hermes-agent/venv/bin:/Users/carlsapp/.hermes/hermes-agent/node_modules/.bin:/opt/homebrew/Cellar/node/25.2.1/bin:/Users/carlsapp/bin:/Users/carlsapp/.local/bin:/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin"

cd /Users/carlsapp/.hermes/hermes-agent
exec /Users/carlsapp/.hermes/hermes-agent/venv/bin/python -m hermes_cli.main gateway run --replace
