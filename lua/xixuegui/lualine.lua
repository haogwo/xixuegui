local palette = require("xixuegui.palette")

local M = {}

local function mode_colors(accent)
  return {
    a = { fg = palette.background, bg = accent, gui = "bold" },
    b = { fg = palette.foreground, bg = palette.cursor_background },
    c = { fg = palette.foreground, bg = palette.background },
  }
end

M.theme = {
  normal = mode_colors(palette.neon.mint),
  insert = mode_colors(palette.neon.sky),
  visual = mode_colors(palette.ansi[14]),
  replace = mode_colors(palette.ansi[10]),
  command = mode_colors(palette.ansi[12]),
  terminal = mode_colors(palette.neon.mint),
  inactive = {
    a = { fg = palette.ansi[9], bg = palette.cursor_background },
    b = { fg = palette.ansi[9], bg = palette.cursor_background },
    c = { fg = palette.ansi[9], bg = palette.background },
  },
}

M.diff = {
  added = palette.neon.mint,
  modified = palette.ansi[12],
  removed = palette.ansi[10],
}

M.filetype_icon = palette.neon.sky

return M
