#!/usr/bin/env bash
# Back up the contents of ~/pdrive into the root of Proton Drive (/my-files).
# Unchanged files are skipped; changed files get a new revision (version history).
# Files deleted locally are NOT deleted in Proton Drive.
set -euo pipefail

SRC="$HOME/pdrive"
DEST_PARENT="/my-files"
PROTON_DRIVE="$HOME/.local/bin/proton-drive"

shopt -s dotglob nullglob
ITEMS=("$SRC"/*)

"$PROTON_DRIVE" filesystem upload \
  --file-conflict-strategy create-new-revision \
  --folder-conflict-strategy merge \
  "${ITEMS[@]}" "$DEST_PARENT"
