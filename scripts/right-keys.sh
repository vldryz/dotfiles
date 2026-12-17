#!/bin/bash
# Manage one system-wide job from any checkout. Only installation and removal
# need administrator privileges. Never run a login user's dotfiles as root.
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin

src="$(cd "$(dirname "${BASH_SOURCE[0]}")/../keyboard" && pwd -P)"
label=local.hidutil.right-keys
job="system/$label"
helper="/Library/PrivilegedHelperTools/$label"
plist="/Library/LaunchDaemons/$label.plist"

loaded() { launchctl print "$job" >/dev/null 2>&1; }
current() {
  [[ -f $helper && ! -L $helper && -f $plist && ! -L $plist ]] &&
    [[ $(stat -f '%u:%g:%Lp' "$helper") == 0:0:755 ]] &&
    [[ $(stat -f '%u:%g:%Lp' "$plist") == 0:0:644 ]] &&
    cmp -s "$src/right-keys.zsh" "$helper" &&
    cmp -s "$src/$label.plist" "$plist" && loaded
}

case ${1:-status} in
  current) current ;;
  status)
    if ! loaded; then echo "System job is not loaded"; exit 1; fi
    echo "System job loaded"
    launchctl print "$job" | awk '/runs =|last exit code =|run interval =/'
    /bin/zsh -f "$helper" check
    ;;
  install)
    if current; then echo "System key remaps are already installed"; exit 0; fi
    [[ -x /usr/bin/jq ]] || { echo "This setup requires macOS with /usr/bin/jq" >&2; exit 1; }
    plutil -lint "$src/$label.plist"
    /bin/zsh -fn "$src/right-keys.zsh"
    for file in "$helper" "$plist"; do
      if [[ -L $file || ( -e $file && ! -f $file ) ]]; then
        echo "Unexpected file at $file" >&2
        exit 1
      fi
    done
    # The job must work before any user's home directory is available.
    if [[ ! -d ${helper%/*} ]]; then
      sudo /usr/bin/install -d -o root -g wheel -m 755 "${helper%/*}"
    fi
    sudo /usr/bin/install -o root -g wheel -m 755 "$src/right-keys.zsh" "$helper"
    sudo /usr/bin/install -o root -g wheel -m 644 "$src/$label.plist" "$plist"
    if loaded; then sudo /bin/launchctl bootout "$job"; fi
    sudo /bin/launchctl enable "$job"
    sudo /bin/launchctl bootstrap system "$plist"
    echo "Installed the system key remaps"
    ;;
  uninstall)
    if loaded; then sudo /bin/launchctl bootout "$job"; fi
    # A disconnected keyboard can make live cleanup fail. Still remove the
    # launchd files so the remaps don't come back at the next boot.
    if [[ -f $helper && ! -L $helper ]]; then
      /bin/zsh -f "$helper" remove ||
        echo "Warning: If any remaps remain, reconnect the keyboard or restart." >&2
    fi
    sudo /bin/rm -f "$plist" "$helper"
    echo "Uninstalled the system key remapping job"
    ;;
  *) echo "Usage: $0 [status|install|uninstall]" >&2; exit 2 ;;
esac
