# Lamport Browser

The LAMPORT OS web browser: Chromium with the LAMPORT name, icon and dark theme, and the Phantom wallet extension added automatically.

<img width="1280" height="640" alt="image" src="https://github.com/user-attachments/assets/f21779be-1595-418b-a943-3e65315e12eb" />



## How it works

Lamport Browser is **not** a recompiled Chromium. It uses the Chromium package your Linux distribution maintains (so it keeps getting security updates) and customises it with:

| Change | How | File |
|---|---|---|
| Phantom wallet, pinned to the toolbar | Chromium enterprise policy installs it from the Chrome Web Store on first launch | `policies/lamport.json` |
| Dark `#141414` toolbar | `BrowserThemeColor` policy | `policies/lamport.json` |
| "Lamport Browser" name and compass icon | Launcher override in `/usr/local/share/applications` | `install.sh` |

Phantom is closed source and is **not** bundled here; every user gets Phantom's official, current build from the Chrome Web Store. Phantom's extension ID is `bfnaelmomeimhlpmgjnjophhpkkoljpa`.

## Install

On any Debian or Ubuntu-based Linux with Chromium installed:

```bash
sudo apt install chromium
sudo ./install.sh
```

## Uninstall

```bash
sudo rm /etc/chromium/policies/managed/lamport.json /usr/local/share/applications/chromium.desktop
```

## Chromium source

To get the full Chromium source code that Debian builds from:

```bash
apt-get source chromium
```

Upstream: <https://chromium.googlesource.com/chromium/src>
3Y9A6Qw7Cd8z7BBy3yGkr5MwCp9WGjvh15q1VP9Npump
