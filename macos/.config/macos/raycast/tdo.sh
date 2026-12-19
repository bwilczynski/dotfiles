#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title tdo
# @raycast.mode silent
# @raycast.description Open Twydo in a dedicated Ghostty window

# Use a login shell for Homebrew and mise.
/usr/bin/open -n -a /Applications/Ghostty.app --args \
  --working-directory="$HOME" -e /bin/zsh -lc 'exec mise exec -- tdo'
