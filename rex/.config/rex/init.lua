-- Rex config (macOS only). Rex's default Mac shortcuts plus the bindings below.

-- Pane navigation: cmd+alt+hjkl, alongside the default shortcuts.
rex.bind("cmd+alt+h", "pane.focus", { direction = "left" })
rex.bind("cmd+alt+j", "pane.focus", { direction = "down" })
rex.bind("cmd+alt+k", "pane.focus", { direction = "up" })
rex.bind("cmd+alt+l", "pane.focus", { direction = "right" })
