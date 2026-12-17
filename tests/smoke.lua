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

local function check()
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
    Type = "#69ff94",
    String = "#ff92df",
    Number = "#ffb86c",
    Operator = "#ff79c6",
  })

  check_colors({
    ["@variable"] = "#f8f8f2",
    ["@variable.parameter"] = "#d6acff",
    ["@variable.member"] = "#8be9fd",
    ["@module"] = "#8be9fd",
    ["@function"] = "#bd93f9",
    ["@function.call"] = "#bd93f9",
    ["@function.method"] = "#bd93f9",
    ["@function.method.call"] = "#bd93f9",
    ["@function.builtin"] = "#bd93f9",
    ["@type"] = "#69ff94",
    ["@type.definition"] = "#69ff94",
    ["@constructor"] = "#69ff94",
    ["@keyword"] = "#ffffa5",
    ["@keyword.type"] = "#ffffa5",
    ["@keyword.import"] = "#ffffa5",
    ["@string"] = "#ff92df",
    ["@string.regexp"] = "#ff92df",
    ["@string.escape"] = "#ff79c6",
    ["@number"] = "#ffb86c",
    ["@boolean"] = "#ffb86c",
    ["@constant"] = "#ffb86c",
    ["@operator"] = "#ff79c6",
    ["@punctuation.bracket"] = "#f8f8f2",
    ["@attribute"] = "#ffb86c",
    ["@label"] = "#ffb86c",
    ["@lsp.type.variable"] = "#f8f8f2",
    ["@lsp.type.parameter"] = "#d6acff",
    ["@lsp.type.property"] = "#8be9fd",
    ["@lsp.type.function"] = "#bd93f9",
    ["@lsp.type.method"] = "#bd93f9",
    ["@lsp.type.class"] = "#69ff94",
    ["@lsp.type.struct"] = "#69ff94",
    ["@lsp.type.type"] = "#69ff94",
    ["@lsp.type.keyword"] = "#ffffa5",
    ["@lsp.type.modifier"] = "#ffffa5",
    ["@lsp.type.string"] = "#ff92df",
    ["@lsp.type.regexp"] = "#ff92df",
    ["@lsp.type.number"] = "#ffb86c",
    ["@lsp.type.enumMember"] = "#ffb86c",
    ["@lsp.type.operator"] = "#ff79c6",
    ["@lsp.type.namespace"] = "#8be9fd",
    ["@lsp.type.event"] = "#8be9fd",
    ["@lsp.type.decorator"] = "#ffb86c",
    ["@lsp.type.label"] = "#ffb86c",
  })

  check_colors({
    ["@variable.parameter.python"] = "#d6acff",
    ["@function.call.python"] = "#bd93f9",
    ["@function.method.call.python"] = "#bd93f9",
    ["@variable.member.swift"] = "#8be9fd",
    ["@type.swift"] = "#69ff94",
    ["@keyword.type.swift"] = "#ffffa5",
    ["@lsp.type.variable.python"] = "#f8f8f2",
    ["@lsp.type.function.python"] = "#bd93f9",
    ["@lsp.type.property.swift"] = "#8be9fd",
    ["@lsp.type.class.swift"] = "#69ff94",
  })

  assert(hl("@function.builtin").italic == true)
  assert(hl("@keyword").bold == true)
  assert(hl("@type").bold == true)

  check_distinct({
    "@variable",
    "@variable.parameter",
    "@variable.member",
    "@function",
    "@type",
    "@keyword.type",
    "@string",
    "@number",
    "@operator",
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
