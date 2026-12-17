# xixuegui.nvim · 吸血鬼

A true-color Neovim theme based on Dracula, with some personal tweaks. It
renders Vim's default highlighting with the supplied Dracula terminal palette,
then applies shared semantic roles to Vim syntax, Tree-sitter captures and LSP
semantic tokens.

## Neon palette style

The theme keeps Dracula's dark, slightly violet base (`#282a36`) and soft
off-white foreground (`#f8f8f2`), then applies brighter neon accents on top.
Surfaces stay quiet: the cursor line is `#45475a`, popup backgrounds reuse
`#282a36`, and the selected popup row is `#6272a4`. This avoids pure-black glare
while letting syntax colors carry the contrast.

The neon look combines three theme-specific accents in `palette.neon` (sky
`#5fd7ff`, mint `#87ffaf`, and rose `#ffd7d7`) with the brightest Dracula ANSI
accents: neon yellow `#ffffa5`, neon pink `#ff92df`, icy cyan `#a4ffff`, coral
red `#ff6e6e`, and pale lavender `#d6acff`.

| Role | Color | Palette source | Style | Typical highlights |
| --- | --- | --- | --- | --- |
| Variable | `#f8f8f2` | `foreground` | none | `Identifier`, `@variable`, `@lsp.type.variable` |
| Parameter | `#d6acff` | `ansi[13]` | none | `@variable.parameter`, `@lsp.type.parameter` |
| Member / module | `#5fd7ff` | `neon.sky` | none | `@variable.member`, `@property`, `@field`, `@module`, `@namespace`, `@lsp.type.property` |
| Function / method | `#a4ffff` | `ansi[15]` | none | `Function`, `@function`, `@function.call`, `@function.method`, `@lsp.type.function`, `@lsp.type.method` |
| Type / constructor | `#87ffaf` | `neon.mint` | bold | `Type`, `@type`, `@constructor`, `@lsp.type.class`, `@lsp.type.struct`, `@lsp.type.type` |
| Keyword / operator / label | `#ffffa5` | `ansi[12]` | bold | `Keyword`, `Statement`, `@keyword`, `@operator`, `@label`, `@lsp.type.keyword`, `@lsp.type.modifier` |
| String / regexp | `#ff92df` | `ansi[14]` | none | `String`, `@string`, `@string.regexp`, `@lsp.type.string` |
| Constant / number / boolean | `#ff6e6e` | `ansi[10]` | none | `Constant`, `Number`, `Boolean`, `@constant`, `@number`, `@boolean`, `@lsp.type.number` |
| Punctuation / escape / attribute | `#ffd7d7` | `neon.rose` | none | `Delimiter`, `@punctuation`, `@string.escape`, `@attribute`, `@lsp.type.decorator` |
| Comment | `#6272a4` | `ansi[9]` | none | `Comment`, `@comment`, `@lsp.type.comment` |

The role separation is intentional:

- **Neutral identifiers stay readable.** Plain variables use the foreground
  color, so parameters, members, and calls stand out without making every token
  glow.
- **Cool colors describe data structure and calls.** Members and modules use
  deep sky cyan, functions use icy cyan, and types use mint green. Members and
  functions share the cyan family but differ in brightness and saturation.
- **Warm colors describe language structure and literals.** Keywords and
  operators use neon yellow, strings use neon pink, and constants use coral red.
  Pale rose is reserved for punctuation, escapes, and attributes so delimiters
  stay visible without competing with keywords.
- **Bold is structural.** Only types, keywords, and operators are bold; there is
  no italic styling. Builtin functions, types, and parameters keep the same
  color and weight as their non-builtin counterparts.
- **One role table for every source.** Vim syntax, Tree-sitter captures, and LSP
  semantic tokens (`@lsp.type.*`) resolve to the same semantic roles, so LSP
  tokens do not introduce a second, conflicting palette.
- **Comments recede.** Comments and line numbers use muted slate `#6272a4`,
  forming the lowest visual layer; the active line number uses `#bd93f9` for
  orientation.

## lualine

`lua/xixuegui/lualine.lua` defines the statusline theme from the palette, and
`lua/lualine/themes/xixuegui.lua` exposes it to lualine as
`theme = "xixuegui"`. The module also exports `diff` and `filetype_icon` colors
for component overrides. lualine remains optional; the theme does not require it
at startup.

| Mode | Accent |
| --- | --- |
| Normal / Terminal | `#5fd7ff` |
| Insert | `#87ffaf` |
| Visual | `#ff92df` |
| Replace | `#ff6e6e` |
| Command | `#ffffa5` |

The mode accents use the theme's neon roles: sky cyan for normal and terminal,
mint green for insert, neon pink for visual, coral red for replace, and neon
yellow for command. Each mode uses the dark background as text color for the
bold `a` segment, `#45475a` and `#282a36` surfaces for `b` and `c`, and muted
`#6272a4` text for inactive windows. Diff colors use mint, neon yellow, and coral
red; the filetype icon uses sky cyan.

Requires Neovim 0.12 or newer. The theme has no runtime plugin dependencies.
Tree-sitter parsers and queries are installed separately by the user.

For local development, add this directory to `runtimepath` before loading the
theme:

```lua
vim.opt.runtimepath:prepend("/path/to/xixuegui.nvim")
vim.o.termguicolors = true
vim.cmd.colorscheme("xixuegui")
```

The palette lives in `lua/xixuegui/palette.lua`. Shared role definitions live
in `roles.lua`; `highlights.lua` maps those roles onto Vim syntax, Tree-sitter
captures and LSP semantic token groups. lualine colors live in `lualine.lua`
and are exposed through `lua/lualine/themes/xixuegui.lua`. Language overrides
live in `languages/<language>.lua` and are listed in `languages/init.lua`. A
language only needs a module when the shared roles do not provide enough
distinction. Parser installation, LSP setup and Tree-sitter activation remain in
the user's Neovim configuration.

Run the standalone smoke test from this directory with:

```sh
nvim --clean -n --headless "+luafile tests/smoke.lua" +qa
```
