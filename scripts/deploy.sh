#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="$SCRIPT_DIR/../.env"

if [[ -f "$ENV_FILE" ]]; then
  # Export only KEY=VALUE lines; skip comments and blank lines
  set -o allexport
  # shellcheck source=/dev/null
  source "$ENV_FILE"
  set +o allexport
fi

: "${GITHUB_TOKEN:?GITHUB_TOKEN is not set. Add it to .env or export it.}"
: "${BASIC_AUTH_PASSWORD:?BASIC_AUTH_PASSWORD is not set. Add it to .env or export it.}"

sam deploy --parameter-overrides \
  GitHubToken="$GITHUB_TOKEN" \
  BasicAuthPassword="$BASIC_AUTH_PASSWORD" \
  "$@"
