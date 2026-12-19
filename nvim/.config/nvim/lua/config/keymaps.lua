-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local ns = vim.api.nvim_create_namespace("nvim.multicursor")

vim.keymap.set("n", "<C-l>", function()
  if #vim.api.nvim_buf_get_extmarks(0, ns, 0, -1, { limit = 1 }) > 0 then
    vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
  else
    vim.cmd.wincmd("l")
  end
end, { desc = "Clear multicursors or go to right window" })
