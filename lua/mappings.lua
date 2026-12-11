require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("n", "ç", ":")
map("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory"})

-- :CheatSheet toggles ~/Documents/nvim-cheatsheet.md in a bottom half-height split
local cheatsheet = vim.fn.expand "~/Documents/nvim-cheatsheet.md"
vim.api.nvim_create_user_command("CheatSheet", function()
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    if vim.api.nvim_buf_get_name(vim.api.nvim_win_get_buf(win)) == cheatsheet then
      vim.api.nvim_win_close(win, false)
      return
    end
  end
  vim.cmd("botright split " .. vim.fn.fnameescape(cheatsheet))
  vim.api.nvim_win_set_height(0, math.floor(vim.o.lines / 2))
end, { desc = "Toggle the nvim cheat sheet" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
-- Disable mappings
local nomap = vim.keymap.del

nomap("n", "<C-n>")

