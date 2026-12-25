rex.bind("alt+f", "toggle_floating")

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
