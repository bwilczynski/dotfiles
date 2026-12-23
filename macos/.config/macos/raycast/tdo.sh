#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title tdo
# @raycast.mode silent
# @raycast.description Open or focus Twydo in its own Ghostty window

# Keep one Ghostty process: a second instance (`open -n`) shares the bundle ID,
# so app hotkeys could no longer tell tdo from a normal terminal.
if ! pgrep -xq ghostty; then
  /usr/bin/open -a Ghostty --args --initial-window=false
fi

# Match by TTY; Ghostty reports the pid of its login wrapper, not of tdo. The tdo
# daemon has no TTY and drops out.
ttys=$(ps -axo tty=,ucomm= | awk '$2 == "tdo" && $1 != "??" { print "/dev/" $1 }')

/usr/bin/osascript - $ttys <<'APPLESCRIPT'
on run tdoTtys
  tell application "Ghostty"
    repeat with t in terminals
      if tdoTtys contains (tty of t) then
        focus t
        activate
        return
      end if
    end repeat

    -- Start from the normal shell: Ghostty keeps a window open after its
    -- `command` exits, and `wait after command` does not override that.
    set cfg to new surface configuration
    set initial working directory of cfg to POSIX path of (path to home folder)
    set initial input of cfg to "exec mise exec -- tdo" & linefeed
    set w to new window with configuration cfg
    set name override of focused terminal of selected tab of w to "tdo"
    activate
  end tell
end run
APPLESCRIPT
