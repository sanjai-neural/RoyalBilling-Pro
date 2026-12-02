#!/bin/bash
# Run this ONCE from inside the Royal Billing folder (right-click -> Open the
# first time, for Gatekeeper). It creates a real Finder alias on your Desktop
# called "Royal Billing" that starts the app directly - you won't need to
# open this folder again afterwards. Safe to run again if needed.
cd "$(dirname "$0")"
HERE="$(pwd)"
TARGET="$HERE/Start Billing (Mac).command"
ICON="$HERE/icon.png"
DESKTOP="$HOME/Desktop"
ALIAS="$DESKTOP/Royal Billing"

if [ ! -f "$TARGET" ]; then
  echo "Could not find \"Start Billing (Mac).command\" next to this file."
  echo "Make sure this file is still inside the Royal Billing folder, then try again."
  read -p "Press Enter to close..."
  exit 1
fi

# Give the app its own icon (so the shortcut shows a logo, not a blank script
# icon). Uses macOS's own icon-setting API - no extra tools, no GUI automation.
if [ -f "$ICON" ]; then
  osascript <<ICONSCRIPT >/dev/null 2>&1
use framework "AppKit"
use scripting additions
set imgPath to "$ICON"
set theImage to (current application's NSImage's alloc()'s initWithContentsOfFile:imgPath)
current application's NSWorkspace's sharedWorkspace()'s setIcon:theImage forFile:"$TARGET" options:0
ICONSCRIPT
fi

# Remove any shortcut left over from an earlier attempt, so this is safe to re-run.
rm -f "$ALIAS" 2>/dev/null

ERR=$(osascript <<APPLESCRIPT 2>&1
tell application "Finder"
  set newAlias to make alias file to POSIX file "$TARGET" at desktop
  set name of newAlias to "Royal Billing"
end tell
APPLESCRIPT
)
STATUS=$?

echo ""
if [ $STATUS -ne 0 ]; then
  echo "Could not create the Desktop shortcut automatically (error below)."
  echo "You can still start the app directly by double-clicking this file:"
  echo "  $TARGET"
  echo ""
  echo "Details: $ERR"
else
  # Also stamp the icon directly on the alias, so it shows up even if Finder
  # doesn't immediately mirror the original file's new icon.
  if [ -f "$ICON" ]; then
    osascript <<ICONSCRIPT2 >/dev/null 2>&1
use framework "AppKit"
use scripting additions
set imgPath to "$ICON"
set theImage to (current application's NSImage's alloc()'s initWithContentsOfFile:imgPath)
current application's NSWorkspace's sharedWorkspace()'s setIcon:theImage forFile:"$ALIAS" options:0
ICONSCRIPT2
  fi
  echo "Done! A \"Royal Billing\" shortcut is now on your Desktop."
  echo "Double-click it any time to start the billing software."
fi
read -p "Press Enter to close..."
