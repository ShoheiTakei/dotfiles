rex.bind("cmd+k", "com.superlogical.terminal.clear")
rex.bind("cmd+enter", "client.window.fullscreen.toggle")
rex.bind("cmd+shift+,", "client.config.reload")
rex.bind("cmd+b", "client.sidebar.toggle")

rex.bind("cmd+n", "client.window.new")
rex.bind("cmd+shift+n", "session.new")

rex.bind("cmd+shift+up", "client.prompt.previous")
rex.bind("cmd+shift+down", "client.prompt.next")

rex.bind("cmd+ctrl+=", "pane.balance")
for _, dir in ipairs({ "left", "right", "up", "down" }) do
  rex.bind("cmd+ctrl+" .. dir, "pane.resize", { direction = dir })
  rex.bind("ctrl+s>" .. dir, "pane.resize", { direction = dir })
end

rex.bind("ctrl+s>ctrl+s", "pane.send_key", { key = "ctrl+s" })
rex.bind("ctrl+s>w", "session.switch")
rex.bind("ctrl+s>n", "session.new")
rex.bind("ctrl+s>r", "session.rename")
rex.bind("ctrl+s>j", "session.next")
rex.bind("ctrl+s>k", "session.previous")
rex.bind("ctrl+s>q", "session.close")
rex.bind("ctrl+s>x", "pane.copy_mode.enter")
rex.bind("ctrl+s>=", "pane.balance")

rex.bind("alt+n", "pane.split.auto")
rex.bind("alt+i", "client.tab.move.backward")
rex.bind("alt+o", "client.tab.move.forward")
