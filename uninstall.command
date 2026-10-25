#!/bin/bash
set -euo pipefail
APP="$HOME/Applications/ClipNest.app"
if [[ -d "$APP" ]]; then
    osascript -e 'tell application id "dev.clipnest.clipboard.local" to quit' 2>/dev/null || true
    rm -rf "$APP"
    echo "ClipNest was removed."
else
    echo "ClipNest was not found in ~/Applications."
fi
printf '\nClipboard history was NOT deleted. To remove it separately, run:\n'
printf 'rm -rf "$HOME/Library/Application Support/ClipNest"\n'
