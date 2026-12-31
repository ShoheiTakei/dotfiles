local function toggle(root)
  return function()
    local fyler = require("fyler")
    -- getcwd() is nil unless the finder is open in this tab
    if fyler.getcwd() then
      fyler.close()
    else
      fyler.open({ root_path = root() })
    end
  end
end

return {
  -- LazyVim enables the Snacks explorer by default
  {
    "folke/snacks.nvim",
    opts = { explorer = { enabled = false } },
    keys = {
      { "<leader>fe", false },
      { "<leader>fE", false },
      { "<leader>e", false },
      { "<leader>E", false },
    },
  },
  {
    "FylerOrg/fyler.nvim",
    lazy = false, -- needed to take over directory buffers (`nvim .`)
    keys = {
      { "<leader>e", toggle(function()
        return LazyVim.root()
      end), desc = "Explorer Fyler (root dir)" },
      { "<leader>E", toggle(function()
        return vim.fn.getcwd()
      end), desc = "Explorer Fyler (cwd)" },
      { "<leader>fe", "<leader>e", desc = "Explorer Fyler (root dir)", remap = true },
      { "<leader>fE", "<leader>E", desc = "Explorer Fyler (cwd)", remap = true },
    },
    opts = {
      kind = "split_left_most",
      follow_root_dir = false, -- don't change the tab's cwd
      integrations = { icon = "mini_icons" },
      extensions = {
        git = { enabled = true },
        trash = { enabled = true },
        watcher = { enabled = true },
      },
      hooks = {
        on_rename = function(from, to)
          Snacks.rename.on_rename_file(from, to, function()
            local buf = vim.fn.bufnr(from)
            if buf > 0 then
              pcall(vim.api.nvim_buf_set_name, buf, to)
            end
          end)
        end,
      },
      ui = {
        indent_guides = true,
        -- Show dotfiles by default. An empty list would be merged with the default { "dotfiles" }.
        hidden_items = { switches = { "none" } },
      },
      mappings = {
        n = {
          ["g."] = {
            action = function(finder)
              local switches = finder.cache.ui.hidden_items.switches
              switches.dotfiles = not switches.dotfiles
              finder:refresh()
            end,
            desc = "Toggle hidden files",
          },
        },
      },
    },
  },
}
