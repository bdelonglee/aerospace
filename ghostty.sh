#!/bin/bash
# Usage: ghostty.sh focus|new
#   focus: focus an existing Ghostty window (prefers workspace T); create one if none exist
#   new:   always open a new window in the running Ghostty instance
AS=/opt/homebrew/bin/aerospace

new_window() {
  if pgrep -xq ghostty; then
    osascript -e 'tell application "Ghostty" to new window' -e 'tell application "Ghostty" to activate'
  else
    open -a Ghostty
  fi
}

case "$1" in
  focus)
    id=$($AS list-windows --monitor all --app-bundle-id com.mitchellh.ghostty --format '%{workspace} %{window-id}' \
         | sort -k1,1 -s | awk '$1=="T"{print $2; f=1; exit} NR==1{first=$2} END{if(!f) print first}' | head -1)
    if [ -n "$id" ]; then $AS focus --window-id "$id"; else new_window; fi
    ;;
  new) new_window ;;
  *) echo "usage: $0 focus|new" >&2; exit 1 ;;
esac
