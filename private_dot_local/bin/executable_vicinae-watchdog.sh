#!/usr/bin/env bash
set -euo pipefail

if ! timeout 5 /usr/local/bin/vicinae ping >/dev/null 2>&1; then
  systemctl --user restart vicinae.service
fi
