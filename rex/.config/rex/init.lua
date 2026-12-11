-- Rex config (macOS only). Rex's default Mac shortcuts plus the bindings below.

-- Pane navigation: cmd+alt+hjkl, alongside the default shortcuts.
rex.bind("cmd+alt+h", "pane.focus", { direction = "left" })
rex.bind("cmd+alt+j", "pane.focus", { direction = "down" })
rex.bind("cmd+alt+k", "pane.focus", { direction = "up" })
rex.bind("cmd+alt+l", "pane.focus", { direction = "right" })

-- Pane moving: cmd+alt+shift+hjkl, the vim-key twin of the default arrow chords.
rex.bind("cmd+alt+shift+h", "pane.move", { direction = "left" })
rex.bind("cmd+alt+shift+j", "pane.move", { direction = "down" })
rex.bind("cmd+alt+shift+k", "pane.move", { direction = "up" })
rex.bind("cmd+alt+shift+l", "pane.move", { direction = "right" })
