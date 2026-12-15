#!/bin/sh
app=/Applications/Screencap.app/Contents/MacOS/Screencap
if [ ! -x "$app" ]; then
  echo "Install Screencap in /Applications from https://github.com/yahorbarkouski/screencap/releases/latest, then open it to set up agent access." >&2
  exit 1
fi
exec "$app" mcp
