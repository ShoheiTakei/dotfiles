rex.mode("pane", { exclusive = true })
rex.bind("alt+w", "client.mode.enter", { name = "pane", once = true })
rex.bind("pane/n", "pane.split.auto")
rex.bind("pane/r", "pane.split.right")
rex.bind("pane/d", "pane.split.down")
rex.bind("pane/x", "pane.close")
rex.bind("pane/f", "pane.zoom")
rex.bind("pane/w", "pane.new_floating")
rex.bind("pane/e", "pane.float")
rex.bind("pane/c", "pane.rename")

rex.mode("tab", { exclusive = true })
rex.bind("alt+t", "client.mode.enter", { name = "tab", once = true })
rex.bind("tab/n", "client.tab.new")
rex.bind("tab/x", "client.tab.close")
rex.bind("tab/r", "client.tab.rename")
rex.bind("tab/h", "client.tab.previous")
rex.bind("tab/l", "client.tab.next")
rex.bind("tab/b", "pane.move_to_new_tab")
for i = 1, 9 do
  rex.bind("tab/" .. i, "client.tab.goto", { index = i })
end

rex.mode("move", { exclusive = true })
rex.bind("alt+m", "client.mode.enter", { name = "move" })
rex.bind("move/enter", "client.mode.exit")
rex.bind("move/alt+m", "client.mode.exit")

for key, dir in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
  rex.bind("alt+" .. key, "pane.focus", { direction = dir })
  rex.bind("pane/" .. key, "pane.focus", { direction = dir })
  rex.bind("move/" .. key, "pane.move", { direction = dir })
end
