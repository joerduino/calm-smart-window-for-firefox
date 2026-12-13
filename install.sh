#!/bin/sh
# Installs Calm Smart Window into Firefox on macOS.
#   sh install.sh                        Firefox in /Applications
#   sh install.sh "/path/to/Firefox.app" another copy (Nightly, Developer Edition…)
# Firefox's own updates keep the files. Run it again after editing smartwindow-tweaks.cfg or after a fresh install.
set -eu

HERE=$(cd "$(dirname "$0")" && pwd)
APP=${1:-/Applications/Firefox.app}
RES="$APP/Contents/Resources"
PREF="$RES/defaults/pref/autoconfig.js"

if [ ! -x "$APP/Contents/MacOS/firefox" ]; then
  echo "Firefox not found at $APP. Pass its path: sh install.sh '/path/to/Firefox.app'" >&2
  exit 1
fi
if [ -f "$PREF" ] && ! grep -q "smartwindow-tweaks.cfg" "$PREF"; then
  echo "$PREF already loads another AutoConfig script; nothing was changed. See \"Already using AutoConfig\" in README.md." >&2
  exit 1
fi
for f in "$RES"/defaults/pref/*.js; do
  if [ -f "$f" ] && [ "$f" != "$PREF" ] && grep -q "general.config.filename" "$f"; then
    echo "$f already loads another AutoConfig script; nothing was changed. See \"Already using AutoConfig\" in README.md." >&2
    exit 1
  fi
done
if [ ! -w "$RES" ]; then
  echo "No permission to write to $RES. Run it again with sudo: sudo sh install.sh" >&2
  exit 1
fi

mkdir -p "$RES/defaults/pref"
# The script first, then the loader: a loader whose script is missing stops Firefox at startup.
cp "$HERE/smartwindow-tweaks.cfg" "$RES/smartwindow-tweaks.cfg"
cp "$HERE/autoconfig.js" "$PREF"

echo "Calm Smart Window installed in $APP."
if pgrep -x firefox >/dev/null 2>&1; then
  echo "Quit Firefox completely (Cmd+Q) and open it again."
fi
