#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title Terminal
# @raycast.mode silent
# @raycast.description Open or focus a Ghostty window, skipping the one running tdo

if ! pgrep -xq ghostty; then
  exec /usr/bin/open -a Ghostty
fi

# Match by TTY; Ghostty reports the pid of its login wrapper, not of tdo. The tdo
# daemon has no TTY and drops out.
ttys=$(ps -axo tty=,ucomm= | awk '$2 == "tdo" && $1 != "??" { print "/dev/" $1 }')

/usr/bin/osascript - $ttys <<'APPLESCRIPT'
on run tdoTtys
  tell application "Ghostty"
    repeat with w in windows
      set t to focused terminal of selected tab of w
      if tdoTtys does not contain (tty of t) then
        focus t
        activate
        return
      end if
    end repeat

    new window
    activate
  end tell
end run
APPLESCRIPT
