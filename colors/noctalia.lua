-- "noctalia" colorscheme — derived from the noctalia-generated kitty theme
-- (~/.config/kitty/themes/noctalia.conf), so nvim follows the wallpaper
-- like the rest of the system. Falls back to a dark teal palette when the
-- file is missing. Restart nvim after a wallpaper change to pick up new colors.

local M = {}

local function read_kitty_theme()
  local home = vim.fn.expand("~")
  local f = io.open(home .. "/.config/kitty/themes/noctalia.conf", "r")
  if not f then return nil end
  local content = f:read("*a")
  f:close()

  local colors = {}
  for line in content:gmatch("[^\r\n]+") do
    local key, hex = line:match("^([%w_]+)%s+#(%x%x%x%x%x%x)$")
    if key and hex then
      colors[key] = "#" .. hex
    end
  end
  if not colors.background then return nil end
  return colors
end

-- Fallback palette (current wallpaper's teal/cyan family)
local FALLBACK = {
  color0 = "#0a3a44", color1 = "#ff6b7a", color2 = "#6fd3d9", color3 = "#4fa8e8",
  color4 = "#7d96ff", color5 = "#c7efff", color6 = "#8fc4f5", color7 = "#b8c2c2",
  color8 = "#5f7070", color9 = "#ff8a94", color10 = "#c9ffff", color11 = "#6fb4ff",
  color12 = "#93a8ff", color13 = "#f3fbff", color14 = "#a8d4ff", color15 = "#f2f3f3",
  background = "#032a33", foreground = "#e9eded", active_border_color = "#6fd3d9",
}

local c = read_kitty_theme() or FALLBACK

-- Transparent editor background so the terminal's frosted look shows through
local TRANSPARENT = true

local bg = TRANSPARENT and "none" or c.background
local fg = c.foreground
local accent = c.active_border_color or c.color2
local surface = c.color0
local surface2 = c.color8
local comment = c.color8
local red = c.color1
local green = c.color2
local blue = c.color3
local purple = c.color4
local light = c.color5
local lightblue = c.color6
local gray = c.color7
local brightred = c.color9

local function hl(group, fg_, bg_, style)
  local attrs = {}
  if fg_ then attrs.fg = fg_ end
  if bg_ then attrs.bg = bg_ end
  if style then
    for s in style:gmatch("[^,]+") do
      s = s:gsub("%s+", "")
      if s == "bold" then attrs.bold = true
      elseif s == "italic" then attrs.italic = true
      elseif s == "underline" then attrs.underline = true
      elseif s == "undercurl" then attrs.undercurl = true
      elseif s == "strikethrough" then attrs.strikethrough = true
      elseif s == "reverse" then attrs.reverse = true
      end
    end
  end
  vim.api.nvim_set_hl(0, group, attrs)
end

-- Base
hl("Normal", fg, bg)
hl("NormalFloat", fg, surface)
hl("NormalNC", fg, bg)
hl("EndOfBuffer", comment, bg)
hl("NonText", comment, bg)
hl("Conceal", comment, bg)
hl("Whitespace", comment, bg)
hl("ColorColumn", nil, surface)
hl("CursorLine", nil, surface)
hl("CursorLineNr", fg, nil, "bold")
hl("CursorColumn", nil, surface)
hl("LineNr", comment, bg)
hl("SignColumn", nil, bg)
hl("FoldColumn", comment, bg)
hl("Folded", comment, surface)
hl("VertSplit", comment, bg)
hl("WinSeparator", comment, bg)
hl("MatchParen", bg, accent, "bold")
hl("Visual", nil, surface2)
hl("VisualNOS", nil, surface2)
hl("Search", bg, accent, "bold")
hl("IncSearch", bg, accent, "bold")
hl("CurSearch", bg, accent, "bold")
hl("Title", blue, nil, "bold")
hl("Directory", blue, nil)
hl("Question", green, nil)
hl("MoreMsg", green, nil)
hl("WarningMsg", brightred, nil)
hl("ErrorMsg", red, nil, "bold")
hl("ModeMsg", fg, nil, "bold")

-- Syntax
hl("Comment", comment, nil, "italic")
hl("Constant", light, nil)
hl("String", green, nil)
hl("Character", green, nil)
hl("Number", light, nil)
hl("Float", light, nil)
hl("Boolean", light, nil)
hl("Identifier", fg, nil)
hl("Function", blue, nil)
hl("Statement", purple, nil)
hl("Conditional", purple, nil)
hl("Repeat", purple, nil)
hl("Label", purple, nil)
hl("Operator", gray, nil)
hl("Keyword", purple, nil)
hl("Exception", purple, nil)
hl("PreProc", lightblue, nil)
hl("Include", lightblue, nil)
hl("Define", lightblue, nil)
hl("Macro", lightblue, nil)
hl("PreCondit", lightblue, nil)
hl("Type", lightblue, nil)
hl("StorageClass", lightblue, nil)
hl("Structure", lightblue, nil)
hl("Typedef", lightblue, nil)
hl("Special", light, nil)
hl("SpecialChar", light, nil)
hl("Tag", purple, nil)
hl("Delimiter", gray, nil)
hl("SpecialComment", comment, nil, "italic")
hl("Debug", light, nil)
hl("Underlined", blue, nil, "underline")
hl("Ignore", comment, nil)
hl("Error", red, nil, "bold")
hl("Todo", brightred, nil, "bold")

-- Popup menu
hl("Pmenu", fg, surface)
hl("PmenuSel", bg, accent, "bold")
hl("PmenuSbar", nil, surface)
hl("PmenuThumb", nil, surface2)

-- Statusline / tabs
hl("StatusLine", fg, surface)
hl("StatusLineNC", comment, surface)
hl("TabLine", comment, surface)
hl("TabLineSel", bg, accent, "bold")
hl("TabLineFill", nil, bg)

-- Diff
hl("DiffAdd", green, surface)
hl("DiffChange", blue, surface)
hl("DiffDelete", red, surface)
hl("DiffText", lightblue, surface)

-- Spelling
hl("SpellBad", red, nil, "undercurl")
hl("SpellCap", blue, nil, "undercurl")
hl("SpellLocal", lightblue, nil, "undercurl")
hl("SpellRare", purple, nil, "undercurl")

-- Diagnostics
hl("DiagnosticError", red, nil)
hl("DiagnosticWarn", brightred, nil)
hl("DiagnosticInfo", blue, nil)
hl("DiagnosticHint", lightblue, nil)
hl("DiagnosticOk", green, nil)
hl("DiagnosticUnderlineError", red, nil, "undercurl")
hl("DiagnosticUnderlineWarn", brightred, nil, "undercurl")
hl("DiagnosticUnderlineInfo", blue, nil, "undercurl")
hl("DiagnosticUnderlineHint", lightblue, nil, "undercurl")
hl("DiagnosticVirtualTextError", red, nil)
hl("DiagnosticVirtualTextWarn", brightred, nil)
hl("DiagnosticVirtualTextInfo", blue, nil)
hl("DiagnosticVirtualTextHint", lightblue, nil)

-- Treesitter
hl("@comment", comment, nil, "italic")
hl("@string", green, nil)
hl("@string.escape", light, nil)
hl("@string.regex", green, nil)
hl("@character", green, nil)
hl("@number", light, nil)
hl("@boolean", light, nil)
hl("@float", light, nil)
hl("@function", blue, nil)
hl("@function.call", blue, nil)
hl("@function.builtin", blue, nil)
hl("@function.macro", lightblue, nil)
hl("@method", blue, nil)
hl("@method.call", blue, nil)
hl("@keyword", purple, nil)
hl("@keyword.function", purple, nil)
hl("@keyword.return", purple, nil)
hl("@keyword.operator", gray, nil)
hl("@conditional", purple, nil)
hl("@repeat", purple, nil)
hl("@label", green, nil)
hl("@operator", gray, nil)
hl("@exception", purple, nil)
hl("@type", lightblue, nil)
hl("@type.builtin", lightblue, nil)
hl("@type.qualifier", lightblue, nil)
hl("@type.definition", lightblue, nil)
hl("@storageclass", lightblue, nil)
hl("@attribute", lightblue, nil)
hl("@constant", light, nil)
hl("@constant.builtin", light, nil)
hl("@constant.macro", light, nil)
hl("@property", lightblue, nil)
hl("@field", lightblue, nil)
hl("@parameter", fg, nil)
hl("@variable", fg, nil)
hl("@variable.builtin", light, nil)
hl("@variable.parameter", fg, nil)
hl("@variable.member", lightblue, nil)
hl("@namespace", lightblue, nil)
hl("@punctuation", gray, nil)
hl("@punctuation.delimiter", gray, nil)
hl("@punctuation.bracket", gray, nil)
hl("@punctuation.special", light, nil)
hl("@tag", purple, nil)
hl("@tag.attribute", lightblue, nil)
hl("@tag.delimiter", gray, nil)
hl("@constructor", lightblue, nil)
hl("@include", lightblue, nil)
hl("@preproc", lightblue, nil)
hl("@error", red, nil, "bold")
hl("@markup.heading", blue, nil, "bold")
hl("@markup.strong", fg, nil, "bold")
hl("@markup.italic", fg, nil, "italic")
hl("@markup.underline", blue, nil, "underline")
hl("@markup.strikethrough", gray, nil, "strikethrough")
hl("@markup.link", blue, nil, "underline")
hl("@markup.link.url", blue, nil, "underline")
hl("@markup.raw", green, nil)
hl("@markup.list", gray, nil)
hl("@markup.quote", gray, nil, "italic")
hl("@markup.code", green, nil)
hl("@markup.math", light, nil)
hl("@markup.environment", lightblue, nil)
hl("@markup.emphasis", fg, nil, "italic")
hl("@markup.strong.emphasis", fg, nil, "bold,italic")
hl("@diff.plus", green, nil)
hl("@diff.minus", red, nil)
hl("@diff.delta", blue, nil)

-- Git signs
hl("GitSignsAdd", green, nil)
hl("GitSignsChange", blue, nil)
hl("GitSignsDelete", red, nil)
hl("GitSignsAddLn", green, nil)
hl("GitSignsChangeLn", blue, nil)
hl("GitSignsDeleteLn", red, nil)
hl("GitSignsAddNr", green, nil)
hl("GitSignsChangeNr", blue, nil)
hl("GitSignsDeleteNr", red, nil)

-- Neo-tree
hl("NeoTreeNormal", fg, bg)
hl("NeoTreeNormalNC", fg, bg)
hl("NeoTreeIndentMarker", comment, nil)
hl("NeoTreeExpander", comment, nil)
hl("NeoTreeRootName", lightblue, nil, "bold")
hl("NeoTreeDirectoryName", blue, nil)
hl("NeoTreeFileName", fg, nil)
hl("NeoTreeFileIcon", gray, nil)
hl("NeoTreeGitAdded", green, nil)
hl("NeoTreeGitModified", blue, nil)
hl("NeoTreeGitDeleted", red, nil)
hl("NeoTreeGitUntracked", gray, nil)
hl("NeoTreeGitConflict", brightred, nil)
hl("NeoTreeSymbolicLinkTarget", lightblue, nil)
hl("NeoTreeTitleBar", fg, surface)
hl("NeoTreeFloatTitle", fg, surface)
hl("NeoTreeCursorLine", nil, surface)

-- Telescope
hl("TelescopeBorder", comment, nil)
hl("TelescopePromptBorder", comment, nil)
hl("TelescopeResultsBorder", comment, nil)
hl("TelescopePreviewBorder", comment, nil)
hl("TelescopePromptNormal", fg, surface)
hl("TelescopePromptTitle", bg, accent, "bold")
hl("TelescopeResultsTitle", bg, accent, "bold")
hl("TelescopePreviewTitle", bg, accent, "bold")
hl("TelescopeSelection", nil, surface)
hl("TelescopeSelectionCaret", accent, nil, "bold")
hl("TelescopeMatching", accent, nil, "bold")
hl("TelescopePromptPrefix", accent, nil)

-- Blink (autocomplete)
hl("BlinkCmpMenu", fg, surface)
hl("BlinkCmpMenuBorder", comment, nil)
hl("BlinkCmpMenuSelection", bg, accent, "bold")
hl("BlinkCmpDoc", fg, surface)
hl("BlinkCmpDocBorder", comment, nil)
hl("BlinkCmpSignatureHelp", fg, surface)
hl("BlinkCmpSignatureHelpBorder", comment, nil)
hl("BlinkCmpLabelMatch", accent, nil, "bold")
hl("BlinkCmpLabelDeprecated", comment, nil, "strikethrough")
hl("BlinkCmpKindText", gray, nil)
hl("BlinkCmpKindMethod", blue, nil)
hl("BlinkCmpKindFunction", blue, nil)
hl("BlinkCmpKindConstructor", lightblue, nil)
hl("BlinkCmpKindField", lightblue, nil)
hl("BlinkCmpKindVariable", fg, nil)
hl("BlinkCmpKindClass", lightblue, nil)
hl("BlinkCmpKindInterface", lightblue, nil)
hl("BlinkCmpKindModule", lightblue, nil)
hl("BlinkCmpKindProperty", lightblue, nil)
hl("BlinkCmpKindUnit", light, nil)
hl("BlinkCmpKindValue", light, nil)
hl("BlinkCmpKindEnum", lightblue, nil)
hl("BlinkCmpKindKeyword", purple, nil)
hl("BlinkCmpKindSnippet", green, nil)
hl("BlinkCmpKindColor", light, nil)
hl("BlinkCmpKindFile", gray, nil)
hl("BlinkCmpKindReference", light, nil)
hl("BlinkCmpKindFolder", lightblue, nil)
hl("BlinkCmpKindEnumMember", lightblue, nil)
hl("BlinkCmpKindConstant", light, nil)
hl("BlinkCmpKindStruct", lightblue, nil)
hl("BlinkCmpKindEvent", lightblue, nil)
hl("BlinkCmpKindOperator", gray, nil)
hl("BlinkCmpKindTypeParameter", lightblue, nil)

-- Bufferline
hl("BufferLineFill", nil, bg)
hl("BufferLineBackground", comment, nil)
hl("BufferLineBuffer", comment, nil)
hl("BufferLineBufferVisible", gray, nil)
hl("BufferLineBufferSelected", fg, nil, "bold")
hl("BufferLineIndicatorSelected", accent, nil)
hl("BufferLineIndicatorVisible", accent, nil)
hl("BufferLineCloseButton", comment, nil)
hl("BufferLineCloseButtonVisible", gray, nil)
hl("BufferLineCloseButtonSelected", fg, nil)
hl("BufferLineModified", brightred, nil)
hl("BufferLineModifiedVisible", brightred, nil)
hl("BufferLineModifiedSelected", brightred, nil)
hl("BufferLineError", red, nil)
hl("BufferLineErrorVisible", red, nil)
hl("BufferLineErrorSelected", red, nil)
hl("BufferLineWarning", brightred, nil)
hl("BufferLineWarningVisible", brightred, nil)
hl("BufferLineWarningSelected", brightred, nil)
hl("BufferLineInfo", blue, nil)
hl("BufferLineInfoVisible", blue, nil)
hl("BufferLineInfoSelected", blue, nil)
hl("BufferLineHint", lightblue, nil)
hl("BufferLineHintVisible", lightblue, nil)
hl("BufferLineHintSelected", lightblue, nil)
hl("BufferLineSeparator", comment, nil)
hl("BufferLineSeparatorVisible", comment, nil)
hl("BufferLineSeparatorSelected", comment, nil)
hl("BufferLineTab", comment, nil)
hl("BufferLineTabSelected", fg, nil, "bold")
hl("BufferLineTabClose", comment, nil)
hl("BufferLineNumbers", comment, nil)
hl("BufferLineNumbersSelected", fg, nil)

-- Which-key
hl("WhichKey", blue, nil, "bold")
hl("WhichKeyGroup", lightblue, nil)
hl("WhichKeyDesc", fg, nil)
hl("WhichKeySeparator", comment, nil)
hl("WhichKeyFloat", fg, surface)
hl("WhichKeyBorder", comment, nil)
hl("WhichKeyValue", green, nil)

-- Lualine (uses its own theme function, but keep these as fallback)
hl("LualineNormal", bg, accent)
hl("LualineInsert", bg, green)
hl("LualineVisual", bg, purple)
hl("LualineReplace", bg, red)
hl("LualineCommand", bg, blue)
hl("LualineTerminal", bg, lightblue)

-- LSP inlay hints
hl("LspInlayHint", comment, nil)

-- Misc
hl("FloatBorder", comment, nil)
hl("FloatTitle", fg, surface)
hl("QuickFixLine", nil, surface, "bold")
hl("qfLineNr", comment, nil)
hl("qfError", red, nil)

vim.g.noctalia_palette = c

return M