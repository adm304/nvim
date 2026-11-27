-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

-- "<base46 theme>\n<comment color>", written by ~/.dotfiles/.config/theme/apply.py
local theme, comment = "catppuccin", "#7f849c"
local f = io.open(vim.fn.stdpath "state" .. "/theme")
if f then
  theme, comment = f:read "l" or theme, f:read "l" or comment
  f:close()
end

M.base46 = {
	theme = theme,
  transparency = true,

	hl_override = {
		Comment = { italic = true, fg = comment },
		["@comment"] = { italic = true, fg = comment },
	},
}
M.ui = {
  tabufline = {
    enabled= false
  }
}
-- M.nvdash = { load_on_startup = true }
-- M.ui = {
--       tabufline = {
--          lazyload = false
--      }
-- }

return M
