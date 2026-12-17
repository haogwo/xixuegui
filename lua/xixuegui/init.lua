local M = {}

function M.load()
  vim.o.background = "dark"
  vim.cmd.runtime("colors/vim.lua")

  local palette = require("xixuegui.palette")
  require("xixuegui.highlights").apply(palette)
  vim.g.colors_name = "xixuegui"
end

return M
