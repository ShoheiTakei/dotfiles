rex.bind("cmd+k", "com.superlogical.terminal.clear")
rex.bind("cmd+enter", "client.window.fullscreen.toggle")
rex.bind("cmd+shift+,", "client.config.reload")

rex.bind("cmd+n", "client.window.new")
rex.bind("cmd+shift+n", "session.new")

rex.bind("cmd+shift+up", "client.prompt.previous")
rex.bind("cmd+shift+down", "client.prompt.next")

rex.bind("cmd+ctrl+=", "pane.balance")
for _, dir in ipairs({ "left", "right", "up", "down" }) do
  rex.bind("cmd+ctrl+" .. dir, "pane.resize", { direction = dir })
end
