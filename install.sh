#!/bin/bash
# Turns Chromium into Lamport Browser on Debian/Ubuntu-based Linux.
# Run: sudo ./install.sh
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

if [ "$(id -u)" -ne 0 ]; then
  echo "Run as root: sudo ./install.sh" >&2
  exit 1
fi

if [ ! -f /usr/share/applications/chromium.desktop ]; then
  echo "Chromium isn't installed. Install it first: sudo apt install chromium" >&2
  exit 1
fi

# Policies: Phantom extension (from the Chrome Web Store) and dark theme.
install -Dm644 policies/lamport.json /etc/chromium/policies/managed/lamport.json

# Icon and name: an override launcher in /usr/local takes priority over /usr/share.
install -Dm644 icons/compass.svg /usr/share/lamport/icons/compass.svg
mkdir -p /usr/local/share/applications
awk -v icon=/usr/share/lamport/icons/compass.svg -v name="Lamport Browser" '
  /^\[/ { main = ($0 == "[Desktop Entry]") }
  main && /^Icon=/ { $0 = "Icon=" icon }
  main && /^Name\[/ { next }
  main && /^Name=/ { $0 = "Name=" name }
  { print }
' /usr/share/applications/chromium.desktop > /usr/local/share/applications/chromium.desktop

echo "Done. Open Lamport Browser; Phantom installs on first launch (needs internet)."
