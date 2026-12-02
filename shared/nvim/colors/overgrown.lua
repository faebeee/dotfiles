-- "overgrown": palette lifted from the pixel-art night street wallpaper
-- (shared/wallpapers/wallpapers/1168619.png): deep slate-navy shadows, steel
-- blue facades, pale mint neon signs (DVD / WANEELLA), sky-blue shop lights,
-- indigo/violet buildings, a dusty mauve sign glow, moss from the weeds and
-- warm window light used sparingly for numbers and warnings.

local c = {
  bg = "#0f1b28",
  bg_alt = "#0a131e",
  bg_soft = "#162636",
  bg_muted = "#26374d",
  fg = "#dbe1e5",
  fg_dim = "#a0b5c9",
  comment = "#5d7a9a",
  outline = "#314f69",
  div = "#1a3345",

  accent = "#65aacf", -- shop-front sky blue
  accent_2 = "#c7a3c9", -- mauve sign glow
  accent_3 = "#8f96d6", -- indigo facades
  accent_soft = "#b6d4c8", -- pale mint neon
  error = "#d9738a",

  mint = "#9fc9b4",
  sky = "#7fb8dc",
  blue = "#88c2ea",
  violet = "#a09ae0",
  mauve = "#c7a3c9",
  moss = "#9cc59a",
  lamp = "#e0c890",
  rose = "#d9738a",

  bright_accent = "#c9e6f5",
}

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "overgrown"

local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

vim.g.terminal_color_0 = c.bg_alt
vim.g.terminal_color_1 = c.rose
vim.g.terminal_color_2 = c.moss
vim.g.terminal_color_3 = c.lamp
vim.g.terminal_color_4 = c.sky
vim.g.terminal_color_5 = c.mauve
vim.g.terminal_color_6 = c.mint
vim.g.terminal_color_7 = c.fg_dim
vim.g.terminal_color_8 = c.outline
vim.g.terminal_color_9 = c.rose
vim.g.terminal_color_10 = c.moss
vim.g.terminal_color_11 = c.lamp
vim.g.terminal_color_12 = c.blue
vim.g.terminal_color_13 = c.violet
vim.g.terminal_color_14 = c.accent_soft
vim.g.terminal_color_15 = c.fg

hl("Normal", { fg = c.fg, bg = c.bg })
hl("NormalNC", { fg = c.fg, bg = c.bg })
hl("EndOfBuffer", { fg = c.bg, bg = c.bg })
hl("Comment", { fg = c.comment, italic = true })
hl("Constant", { fg = c.lamp })
hl("String", { fg = c.mint })
hl("Character", { fg = c.mint })
hl("Number", { fg = c.lamp })
hl("Boolean", { fg = c.lamp })
hl("Float", { fg = c.lamp })
hl("Identifier", { fg = c.fg })
hl("Function", { fg = c.sky })
hl("Statement", { fg = c.violet })
hl("Conditional", { fg = c.violet })
hl("Repeat", { fg = c.violet })
hl("Label", { fg = c.accent_soft })
hl("Operator", { fg = c.fg_dim })
hl("Keyword", { fg = c.violet })
hl("Exception", { fg = c.rose })
hl("PreProc", { fg = c.mauve })
hl("Type", { fg = c.blue })
hl("Special", { fg = c.accent_soft })
hl("Underlined", { fg = c.accent_soft, underline = true })
hl("Error", { fg = c.error, bold = true })
hl("Todo", { fg = c.bg_alt, bg = c.lamp, bold = true })

hl("Cursor", { fg = c.bg, bg = c.fg })
hl("lCursor", { fg = c.bg, bg = c.fg })
hl("CursorLine", { bg = c.bg_soft })
hl("CursorColumn", { bg = c.bg_soft })
hl("ColorColumn", { bg = c.bg_soft })
hl("Visual", { bg = c.bg_muted })
hl("Search", { fg = c.bg_alt, bg = c.accent_soft })
hl("IncSearch", { fg = c.bg_alt, bg = c.accent_2, bold = true })
hl("CurSearch", { fg = c.bg_alt, bg = c.accent_2, bold = true })
hl("MatchParen", { fg = c.bg_alt, bg = c.accent, bold = true })
hl("WinSeparator", { fg = c.outline })
hl("VertSplit", { fg = c.outline })
hl("LineNr", { fg = c.outline })
hl("CursorLineNr", { fg = c.accent_soft, bold = true })
hl("SignColumn", { bg = c.bg })
hl("FoldColumn", { fg = c.outline, bg = c.bg })
hl("Folded", { fg = c.fg_dim, bg = c.div })
hl("NonText", { fg = c.outline })
hl("Whitespace", { fg = c.div })

hl("StatusLine", { fg = c.fg, bg = c.bg_soft })
hl("StatusLineNC", { fg = c.fg_dim, bg = c.bg_soft })
hl("TabLine", { fg = c.fg_dim, bg = c.bg_soft })
hl("TabLineSel", { fg = c.bg_alt, bg = c.bright_accent, bold = true })
hl("TabLineFill", { bg = c.bg_soft })
hl("WinBar", { fg = c.fg_dim, bg = c.bg })
hl("WinBarNC", { fg = c.comment, bg = c.bg })

hl("Pmenu", { fg = c.fg, bg = c.bg_soft })
hl("PmenuSel", { fg = c.bg_alt, bg = c.accent })
hl("PmenuSbar", { bg = c.bg_muted })
hl("PmenuThumb", { bg = c.accent })
hl("NormalFloat", { fg = c.fg, bg = c.bg_soft })
hl("FloatBorder", { fg = c.outline, bg = c.bg_soft })
hl("FloatTitle", { fg = c.accent_soft, bg = c.bg_soft, bold = true })

hl("Title", { fg = c.accent_soft, bold = true })
hl("Directory", { fg = c.accent })
hl("SpecialKey", { fg = c.outline })

hl("DiffAdd", { bg = "#1c3a36" })
hl("DiffChange", { bg = "#1e2f4a" })
hl("DiffDelete", { fg = c.rose, bg = "#3a2436" })
hl("DiffText", { bg = "#2c4766" })
hl("Added", { fg = c.moss })
hl("Changed", { fg = c.sky })
hl("Removed", { fg = c.rose })

hl("DiagnosticError", { fg = c.error })
hl("DiagnosticWarn", { fg = c.lamp })
hl("DiagnosticInfo", { fg = c.sky })
hl("DiagnosticHint", { fg = c.mint })
hl("DiagnosticVirtualTextError", { fg = c.error, bg = c.bg_soft })
hl("DiagnosticVirtualTextWarn", { fg = c.lamp, bg = c.bg_soft })
hl("DiagnosticVirtualTextInfo", { fg = c.sky, bg = c.bg_soft })
hl("DiagnosticVirtualTextHint", { fg = c.mint, bg = c.bg_soft })
hl("DiagnosticUnderlineError", { undercurl = true, sp = c.error })
hl("DiagnosticUnderlineWarn", { undercurl = true, sp = c.lamp })
hl("DiagnosticUnderlineInfo", { undercurl = true, sp = c.sky })
hl("DiagnosticUnderlineHint", { undercurl = true, sp = c.mint })

hl("GitSignsAdd", { fg = c.moss })
hl("GitSignsChange", { fg = c.sky })
hl("GitSignsDelete", { fg = c.rose })

hl("TelescopeBorder", { fg = c.outline, bg = c.bg_soft })
hl("TelescopeNormal", { fg = c.fg, bg = c.bg_soft })
hl("TelescopePromptBorder", { fg = c.accent, bg = c.bg_soft })
hl("TelescopePromptNormal", { fg = c.fg, bg = c.bg_soft })
hl("TelescopePromptPrefix", { fg = c.accent_2, bg = c.bg_soft })
hl("TelescopeSelection", { fg = c.fg, bg = c.bg_muted })
hl("TelescopeMatching", { fg = c.accent_soft, bold = true })

hl("NeoTreeNormal", { fg = c.fg, bg = c.bg })
hl("NeoTreeNormalNC", { fg = c.fg_dim, bg = c.bg })
hl("NeoTreeFloatBorder", { fg = c.outline, bg = c.bg_soft })
hl("NeoTreeFloatTitle", { fg = c.accent_soft, bg = c.bg_soft, bold = true })
hl("NeoTreeTabActive", { fg = c.fg, bg = c.bg_soft, bold = true })
hl("NeoTreeTabInactive", { fg = c.fg_dim, bg = c.bg })

hl("@variable", { fg = c.fg })
hl("@variable.builtin", { fg = c.mauve, italic = true })
hl("@parameter", { fg = c.fg })
hl("@variable.parameter", { fg = c.fg })
hl("@property", { fg = c.accent_soft })
hl("@field", { fg = c.accent_soft })
hl("@variable.member", { fg = c.accent_soft })
hl("@constructor", { fg = c.blue })
hl("@module", { fg = c.mauve })
hl("@keyword.return", { fg = c.mauve })
hl("@punctuation.delimiter", { fg = c.fg_dim })
hl("@punctuation.bracket", { fg = c.fg_dim })
hl("@tag", { fg = c.sky })
hl("@tag.attribute", { fg = c.mauve })
hl("@tag.delimiter", { fg = c.comment })
