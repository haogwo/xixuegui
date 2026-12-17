vim.opt.runtimepath:prepend(vim.fn.getcwd())
vim.o.termguicolors = true

local function hl(name)
  return vim.api.nvim_get_hl(0, { name = name, link = false })
end

local function color(name, key)
  local value = hl(name)[key]
  return value and string.format("#%06x", value) or nil
end

local function check_colors(expected)
  for name, fg in pairs(expected) do
    local actual = color(name, "fg")
    assert(actual == fg, string.format("%s fg expected %s, got %s", name, fg, tostring(actual)))
  end
end

local function check_distinct(groups)
  for i = 1, #groups do
    for j = i + 1, #groups do
      local first, second = color(groups[i], "fg"), color(groups[j], "fg")
      assert(
        first ~= second,
        string.format("%s and %s share color %s", groups[i], groups[j], tostring(first))
      )
    end
  end
end

local lualine = require("xixuegui.lualine")
local lualine_theme = require("lualine.themes.xixuegui")

local function check_lualine()
  assert(lualine_theme == lualine.theme)
  assert(lualine.theme.normal.a.fg == "#282a36")
  assert(lualine.theme.normal.a.bg == "#87ffaf")
  assert(lualine.theme.normal.a.gui == "bold")
  assert(lualine.theme.normal.b.fg == "#f8f8f2")
  assert(lualine.theme.normal.b.bg == "#45475a")
  assert(lualine.theme.normal.c.fg == "#f8f8f2")
  assert(lualine.theme.normal.c.bg == "#282a36")
  assert(lualine.theme.insert.a.bg == "#5fd7ff")
  assert(lualine.theme.visual.a.bg == "#ff92df")
  assert(lualine.theme.replace.a.bg == "#ff6e6e")
  assert(lualine.theme.command.a.bg == "#ffffa5")
  assert(lualine.theme.terminal.a.bg == "#87ffaf")
  assert(lualine.theme.inactive.a.fg == "#6272a4")
  assert(lualine.theme.inactive.a.bg == "#45475a")
  assert(lualine.theme.inactive.c.fg == "#6272a4")
  assert(lualine.theme.inactive.c.bg == "#282a36")
  assert(lualine.diff.added == "#87ffaf")
  assert(lualine.diff.modified == "#ffffa5")
  assert(lualine.diff.removed == "#ff6e6e")
  assert(lualine.filetype_icon == "#5fd7ff")
end

local function check()
  check_lualine()
  vim.cmd.colorscheme("xixuegui")
  assert(vim.g.colors_name == "xixuegui")
  assert(color("Normal", "bg") == "#282a36")
  assert(color("Comment", "fg") == "#6272a4")
  assert(color("@comment", "fg") == "#6272a4")
  assert(color("LineNr", "fg") == "#6272a4")
  assert(color("LineNrAbove", "fg") == "#6272a4")
  assert(color("LineNrBelow", "fg") == "#6272a4")
  assert(color("CursorLineNr", "fg") == "#bd93f9")
  assert(color("SignColumn", "bg") == "#282a36")
  assert(color("CursorLine", "bg") == "#45475a")
  assert(color("CursorColumn", "bg") == "#45475a")
  assert(color("NormalFloat", "fg") == "#f8f8f2")
  assert(color("NormalFloat", "bg") == "#282a36")
  assert(color("FloatBorder", "bg") == "#282a36")
  for _, group in ipairs({ "Pmenu", "PmenuKind", "PmenuExtra", "PmenuMatch" }) do
    assert(color(group, "bg") == "#282a36")
  end
  for _, group in ipairs({ "PmenuSel", "PmenuMatchSel", "LspSignatureActiveParameter" }) do
    assert(color(group, "bg") == "#6272a4")
  end
  assert(color("PmenuSbar", "bg") == "#282a36")
  assert(color("PmenuThumb", "bg") == "#6272a4")

  check_colors({
    Identifier = "#f8f8f2",
    Statement = "#ffffa5",
    Type = "#87ffaf",
    String = "#ff92df",
    Number = "#ff6e6e",
    Operator = "#ffffa5",
  })

  check_colors({
    ["@variable"] = "#f8f8f2",
    ["@variable.parameter"] = "#d6acff",
    ["@variable.member"] = "#5fd7ff",
    ["@module"] = "#5fd7ff",
    ["@function"] = "#a4ffff",
    ["@function.call"] = "#a4ffff",
    ["@function.method"] = "#a4ffff",
    ["@function.method.call"] = "#a4ffff",
    ["@function.builtin"] = "#a4ffff",
    ["@type"] = "#87ffaf",
    ["@type.definition"] = "#87ffaf",
    ["@constructor"] = "#87ffaf",
    ["@keyword"] = "#ffffa5",
    ["@keyword.type"] = "#ffffa5",
    ["@keyword.import"] = "#ffffa5",
    ["@string"] = "#ff92df",
    ["@string.regexp"] = "#ff92df",
    ["@string.escape"] = "#ffd7d7",
    ["@number"] = "#ff6e6e",
    ["@boolean"] = "#ff6e6e",
    ["@constant"] = "#ff6e6e",
    ["@operator"] = "#ffffa5",
    ["@punctuation.bracket"] = "#ffd7d7",
    ["@attribute"] = "#ffd7d7",
    ["@label"] = "#ffffa5",
    ["@lsp.type.variable"] = "#f8f8f2",
    ["@lsp.type.parameter"] = "#d6acff",
    ["@lsp.type.property"] = "#5fd7ff",
    ["@lsp.type.function"] = "#a4ffff",
    ["@lsp.type.method"] = "#a4ffff",
    ["@lsp.type.class"] = "#87ffaf",
    ["@lsp.type.struct"] = "#87ffaf",
    ["@lsp.type.type"] = "#87ffaf",
    ["@lsp.type.keyword"] = "#ffffa5",
    ["@lsp.type.modifier"] = "#ffffa5",
    ["@lsp.type.string"] = "#ff92df",
    ["@lsp.type.regexp"] = "#ff92df",
    ["@lsp.type.number"] = "#ff6e6e",
    ["@lsp.type.enumMember"] = "#ff6e6e",
    ["@lsp.type.operator"] = "#ffffa5",
    ["@lsp.type.namespace"] = "#5fd7ff",
    ["@lsp.type.event"] = "#5fd7ff",
    ["@lsp.type.decorator"] = "#ffd7d7",
    ["@lsp.type.label"] = "#ffffa5",
  })

  check_colors({
    ["@variable.parameter.python"] = "#d6acff",
    ["@function.call.python"] = "#a4ffff",
    ["@function.method.call.python"] = "#a4ffff",
    ["@variable.member.swift"] = "#5fd7ff",
    ["@type.swift"] = "#87ffaf",
    ["@keyword.type.swift"] = "#ffffa5",
    ["@lsp.type.variable.python"] = "#f8f8f2",
    ["@lsp.type.function.python"] = "#a4ffff",
    ["@lsp.type.property.swift"] = "#5fd7ff",
    ["@lsp.type.class.swift"] = "#87ffaf",
  })

  assert(hl("@function.builtin").italic == nil)
  assert(hl("@type.builtin").italic == nil)
  assert(hl("@variable.builtin").italic == nil)
  assert(hl("@keyword").bold == true)
  assert(hl("@type").bold == true)
  assert(hl("@operator").bold == true)

  check_distinct({
    "@variable",
    "@variable.parameter",
    "@variable.member",
    "@function",
    "@type",
    "@keyword",
    "@string",
    "@number",
  })

  vim.cmd.colorscheme("default")
  vim.cmd.colorscheme("xixuegui")
  assert(color("Comment", "fg") == "#6272a4")
  assert(color("LineNr", "fg") == "#6272a4")
  assert(color("CursorLineNr", "fg") == "#bd93f9")
  assert(color("NormalFloat", "bg") == "#282a36")
  assert(color("Pmenu", "bg") == "#282a36")
  assert(color("@lsp.type.variable", "fg") == "#f8f8f2")
  assert(color("@keyword.type", "fg") == "#ffffa5")
end

local ok, error_message = pcall(check)
if not ok then
  vim.api.nvim_err_writeln(error_message)
  vim.cmd("cquit 1")
end

print("xixuegui smoke test passed")
