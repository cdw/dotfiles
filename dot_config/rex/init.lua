-- Rex config, migrated from ~/.tmux.conf and Ghostty

-- tmux prefix ctrl+b: still send ctrl+b to programs that use it
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- ~/.tmux.conf:29 bind | split-window -h
rex.bind("ctrl+b>shift+\\", "pane.split", { direction = "right" })
-- ~/.tmux.conf:30 bind - split-window -v
rex.bind("ctrl+b>-", "pane.split", { direction = "down" })
