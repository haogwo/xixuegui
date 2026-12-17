local M = {}

function M.groups(palette)
  local colors = {
    variable = palette.foreground,
    parameter = palette.ansi[13],
    member = palette.neon.sky,
    function_ = palette.ansi[15],
    type = palette.neon.mint,
    keyword = palette.ansi[12],
    string = palette.ansi[14],
    constant = palette.ansi[10],
    operator = palette.ansi[12],
    punctuation = palette.neon.rose,
    comment = palette.ansi[9],
    attribute = palette.neon.rose,
  }

  local roles = {
    variable = { fg = colors.variable },
    parameter = { fg = colors.parameter },
    parameter_builtin = { fg = colors.parameter, italic = true },
    member = { fg = colors.member },
    module = { fg = colors.member },
    function_ = { fg = colors.function_ },
    function_builtin = { fg = colors.function_, italic = true },
    type = { fg = colors.type, bold = true },
    type_builtin = { fg = colors.type, bold = true, italic = true },
    keyword = { fg = colors.keyword, bold = true },
    string = { fg = colors.string },
    string_escape = { fg = colors.punctuation },
    constant = { fg = colors.constant },
    operator = { fg = colors.operator, bold = true },
    punctuation = { fg = colors.punctuation },
    comment = { fg = colors.comment },
    attribute = { fg = colors.attribute },
  }

  local groups = {
    variable = {
      "Identifier",
      "@variable",
      "@lsp.type.variable",
    },
    parameter = {
      "@variable.parameter",
      "@lsp.type.parameter",
    },
    parameter_builtin = {
      "@variable.builtin",
      "@variable.parameter.builtin",
    },
    member = {
      "@variable.member",
      "@property",
      "@field",
      "@lsp.type.property",
      "@lsp.type.event",
    },
    module = {
      "@module",
      "@namespace",
      "@lsp.type.namespace",
    },
    function_ = {
      "Function",
      "@function",
      "@function.call",
      "@function.method",
      "@function.method.call",
      "@lsp.type.function",
      "@lsp.type.method",
    },
    function_builtin = {
      "Macro",
      "@function.builtin",
      "@function.macro",
      "@lsp.type.macro",
    },
    type = {
      "Type",
      "Structure",
      "StorageClass",
      "Typedef",
      "@type",
      "@type.definition",
      "@constructor",
      "@lsp.type.class",
      "@lsp.type.enum",
      "@lsp.type.interface",
      "@lsp.type.struct",
      "@lsp.type.type",
      "@lsp.type.typeParameter",
    },
    type_builtin = {
      "@type.builtin",
    },
    keyword = {
      "Keyword",
      "Statement",
      "Conditional",
      "Repeat",
      "Exception",
      "Include",
      "PreProc",
      "Define",
      "PreCondit",
      "Label",
      "@keyword",
      "@keyword.conditional",
      "@keyword.repeat",
      "@keyword.exception",
      "@keyword.return",
      "@keyword.function",
      "@keyword.operator",
      "@keyword.import",
      "@keyword.directive",
      "@keyword.type",
      "@keyword.modifier",
      "@keyword.debug",
      "@keyword.coroutine",
      "@label",
      "@lsp.type.keyword",
      "@lsp.type.modifier",
      "@lsp.type.label",
    },
    string = {
      "String",
      "Character",
      "@string",
      "@string.regexp",
      "@character",
      "@lsp.type.string",
      "@lsp.type.regexp",
    },
    string_escape = {
      "@string.escape",
      "@string.special",
      "@character.special",
    },
    constant = {
      "Constant",
      "Number",
      "Float",
      "Boolean",
      "@constant",
      "@constant.builtin",
      "@constant.macro",
      "@number",
      "@number.float",
      "@boolean",
      "@lsp.type.enumMember",
      "@lsp.type.number",
    },
    operator = {
      "Operator",
      "@operator",
      "@lsp.type.operator",
    },
    punctuation = {
      "Delimiter",
      "@punctuation",
      "@punctuation.bracket",
      "@punctuation.delimiter",
      "@punctuation.special",
    },
    comment = {
      "Comment",
      "@comment",
      "@comment.documentation",
      "@comment.error",
      "@comment.warning",
      "@comment.todo",
      "@comment.note",
      "@lsp.type.comment",
    },
    attribute = {
      "@attribute",
      "@attribute.builtin",
      "@lsp.type.decorator",
    },
  }

  local highlights = {}
  for role, names in pairs(groups) do
    for _, name in ipairs(names) do
      highlights[name] = roles[role]
    end
  end
  return highlights
end

return M
