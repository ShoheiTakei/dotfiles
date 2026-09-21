-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.api.nvim_create_autocmd({ "VimEnter", "ColorScheme" }, {
  callback = function()
    vim.cmd([[highlight Normal guibg=NONE ctermbg=NONE]])
  end,
})

vim.api.nvim_create_autocmd({ "InsertLeave", "CmdlineLeave" }, {
  pattern = "*",
  callback = function()
    vim.system({ "macism", "com.apple.keylayout.ABC" }, { detach = true })
  end,
})

-- zellij の EditScrollback（scroll mode の e）は $TMPDIR/<uuid>.dump に ANSI 付きで
-- 書き出す。通常のバッファで開くと生のエスケープが見えるだけなので、nvim 内蔵の
-- ターミナルエミュレータに解釈させて端末と同じ色で表示する。
-- 無関係な *.dump を巻き込まないよう、ファイル名が UUID のものだけに限定する。
vim.api.nvim_create_autocmd("BufReadPost", {
  pattern = "*.dump",
  callback = function(ev)
    if not vim.fn.fnamemodify(ev.file, ":t"):match("^%x+%-%x+%-%x+%-%x+%-%x+%.dump$") then
      return
    end
    vim.cmd.terminal("cat " .. vim.fn.fnameescape(ev.file))
    vim.cmd.stopinsert()
  end,
})
