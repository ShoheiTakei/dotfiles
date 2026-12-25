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

rex.bind("ctrl+s>ctrl+s", "pane.send_key", { key = "ctrl+s" })
rex.bind("ctrl+s>w", "session.switch")
rex.bind("ctrl+s>n", "session.new")
rex.bind("ctrl+s>r", "session.rename")
rex.bind("ctrl+s>j", "session.next")
rex.bind("ctrl+s>k", "session.previous")
rex.bind("ctrl+s>q", "session.close")
rex.bind("ctrl+s>x", "pane.copy_mode.enter")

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

rex.bind("alt+n", "pane.split.auto")
rex.bind("alt+f", "toggle_floating")
rex.bind("alt+i", "client.tab.move.backward")
rex.bind("alt+o", "client.tab.move.forward")

rex.action({
  name = "toggle_floating",
  title = "Toggle Floating Panes",
  run = function()
    local view, err = rex.session.view({})
    if err then error(err, 0) end

    local floating, visible = {}, false
    for _, window in ipairs(view.windows) do
      if window.window_id == view.active_window_id then
        for _, layer in ipairs(window.layers) do
          if layer.kind == "floating" then
            table.insert(floating, layer.layer_id)
            visible = visible or layer.state ~= "minimized"
          end
        end
      end
    end

    if #floating == 0 then
      rex.client.queue("pane.new_floating")
      return
    end

    for i, id in ipairs(floating) do
      local _, set_err = rex.session.set_layer_state({
        layer_id = id,
        state = visible and "minimized" or "normal",
        focus = not visible and i == #floating,
      })
      if set_err then error(set_err, 0) end
    end
  end,
})
