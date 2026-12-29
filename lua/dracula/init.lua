local M = {}

---@class dracula.Options
---@field mini_icons? boolean set mini.icons highlights; warns if mini.icons is not installed
---@field mini_statusline? boolean set mini.statusline highlights; warns if mini.statusline is not installed
---@field harpoon? boolean set harpoon highlights; warns if harpoon is not installed
---@field fzf_lua? boolean set fzf-lua highlights; warns if fzf-lua is not installed

---@type dracula.Options
local options = {
  mini_icons = false,
  mini_statusline = false,
  harpoon = false,
  fzf_lua = false,
}

---@param opts? dracula.Options
function M.setup(opts)
  options = vim.tbl_extend("force", options, opts or {})
end

---@param c table<string, string> the palette
---@return table<string, vim.api.keyset.highlight>
local function groups(c)
  return {
    -- Editor UI
    Normal = { fg = c.fg, bg = c.bg },
    NormalFloat = { fg = c.fg, bg = c.bg_dark },
    FloatBorder = { fg = c.comment, bg = c.bg_dark },
    FloatTitle = { fg = c.purple, bg = c.bg_dark, bold = true },
    FloatFooter = { link = "FloatTitle" },
    FloatShadow = { bg = "#000000", blend = 80 },
    FloatShadowThrough = { bg = "#000000", blend = 100 },
    Cursor = { fg = c.bg, bg = c.fg },
    lCursor = { link = "Cursor" },
    CursorIM = { link = "Cursor" },
    TermCursor = { link = "Cursor" },
    MCursor = { fg = c.bg, bg = c.purple },
    MCursorVisual = { link = "Visual" },
    CursorLine = { bg = c.current_line },
    CursorColumn = { link = "CursorLine" },
    ColorColumn = { bg = c.bg_dark },
    LineNr = { fg = c.comment },
    LineNrAbove = { link = "LineNr" },
    LineNrBelow = { link = "LineNr" },
    CursorLineNr = { fg = c.yellow, bold = true },
    CursorLineFold = { link = "FoldColumn" },
    CursorLineSign = { link = "SignColumn" },
    SignColumn = { bg = c.bg },
    FoldColumn = { fg = c.comment, bg = c.bg },
    Folded = { fg = c.comment, bg = c.bg_dark },
    VertSplit = { fg = c.bg_dark },
    WinSeparator = { fg = c.bg_dark },
    EndOfBuffer = { fg = c.bg },
    NonText = { fg = c.current_line },
    Whitespace = { fg = c.current_line },
    SpecialKey = { fg = c.comment },
    Conceal = { fg = c.comment },
    Dimmed = { fg = c.comment },
    Directory = { fg = c.purple },
    Title = { fg = c.purple, bold = true },
    Visual = { bg = c.selection },
    VisualNOS = { link = "Visual" },
    Search = { fg = c.bg, bg = c.green },
    CurSearch = { fg = c.bg, bg = c.orange },
    IncSearch = { link = "CurSearch" },
    Substitute = { fg = c.bg, bg = c.pink },
    MatchParen = { fg = c.green, bold = true, underline = true },
    QuickFixLine = { bg = c.current_line, bold = true },
    SnippetTabstop = { bg = c.bg_light },
    SnippetTabstopActive = { bg = c.selection },

    StatusLine = { fg = c.fg, bg = c.current_line },
    StatusLineNC = { fg = c.comment, bg = c.bg_dark },
    StatusLineTerm = { link = "StatusLine" },
    StatusLineTermNC = { link = "StatusLineNC" },
    StatusLineRemote = { fg = c.cyan, bg = c.current_line, bold = true },
    TabLine = { fg = c.comment, bg = c.bg_dark },
    TabLineFill = { bg = c.bg_dark },
    TabLineSel = { fg = c.fg, bg = c.bg, bold = true },
    WinBar = { fg = c.fg, bg = c.bg },
    WinBarNC = { fg = c.comment, bg = c.bg },

    Pmenu = { fg = c.fg, bg = c.bg_dark },
    PmenuSel = { fg = c.fg, bg = c.selection, bold = true },
    PmenuKind = { fg = c.cyan, bg = c.bg_dark },
    PmenuKindSel = { fg = c.cyan, bg = c.selection },
    PmenuExtra = { fg = c.comment, bg = c.bg_dark },
    PmenuExtraSel = { fg = c.comment, bg = c.selection },
    PmenuSbar = { bg = c.bg_light },
    PmenuThumb = { bg = c.comment },
    PmenuMatch = { fg = c.cyan, bg = c.bg_dark, bold = true },
    PmenuMatchSel = { fg = c.cyan, bg = c.selection, bold = true },
    PmenuBorder = { link = "FloatBorder" },
    PmenuShadow = { link = "FloatShadow" },
    PmenuShadowThrough = { link = "FloatShadowThrough" },
    ComplMatchIns = { fg = c.cyan },
    PreInsert = { fg = c.comment },
    ComplHint = { fg = c.comment },
    ComplHintMore = { link = "MoreMsg" },
    WildMenu = { link = "PmenuSel" },

    ModeMsg = { fg = c.fg, bold = true },
    MsgArea = { fg = c.fg },
    MoreMsg = { fg = c.green },
    Question = { fg = c.purple },
    ErrorMsg = { fg = c.red },
    WarningMsg = { fg = c.orange },
    OkMsg = { fg = c.green },
    StderrMsg = { link = "ErrorMsg" },
    StdoutMsg = { link = "MsgArea" },
    MsgSeparator = { link = "StatusLine" },

    SpellBad = { sp = c.red, undercurl = true },
    SpellCap = { sp = c.yellow, undercurl = true },
    SpellLocal = { sp = c.cyan, undercurl = true },
    SpellRare = { sp = c.purple, undercurl = true },

    DiffAdd = { fg = c.green, bg = "#2F4A3A" },
    DiffChange = { bg = "#3A3D52" },
    DiffDelete = { fg = c.red, bg = "#4A2F3A" },
    DiffText = { fg = c.orange, bg = "#4A4040", bold = true },
    DiffTextAdd = { fg = c.green, bg = "#2F4A3A", bold = true },
    Added = { fg = c.green },
    Changed = { fg = c.orange },
    Removed = { fg = c.red },

    -- Syntax
    Comment = { fg = c.comment, italic = true },
    Constant = { fg = c.purple },
    String = { fg = c.yellow },
    Character = { fg = c.pink },
    Regexp = { fg = c.red },
    Number = { fg = c.purple },
    Boolean = { fg = c.purple },
    Float = { fg = c.purple },
    Identifier = { fg = c.fg },
    Function = { fg = c.green },
    Statement = { fg = c.pink },
    Conditional = { fg = c.pink },
    Repeat = { fg = c.pink },
    Label = { fg = c.pink },
    Operator = { fg = c.pink },
    Keyword = { fg = c.pink },
    Exception = { fg = c.pink },
    PreProc = { fg = c.pink },
    Include = { fg = c.pink },
    Define = { fg = c.pink },
    Macro = { fg = c.pink },
    PreCondit = { fg = c.pink },
    Type = { fg = c.cyan, italic = true },
    StorageClass = { fg = c.pink },
    Structure = { fg = c.cyan },
    Typedef = { fg = c.cyan },
    Special = { fg = c.pink },
    SpecialChar = { fg = c.pink },
    Tag = { fg = c.pink },
    Delimiter = { fg = c.fg },
    SpecialComment = { fg = c.comment, italic = true },
    Debug = { fg = c.orange },
    Underlined = { fg = c.cyan, underline = true },
    Ignore = { fg = c.comment },
    Error = { fg = c.red },
    Todo = { fg = c.bg, bg = c.yellow, bold = true },

    -- Diagnostics
    DiagnosticError = { fg = c.red },
    DiagnosticWarn = { fg = c.orange },
    DiagnosticInfo = { fg = c.cyan },
    DiagnosticHint = { fg = c.purple },
    DiagnosticOk = { fg = c.green },
    DiagnosticUnderlineError = { sp = c.red, undercurl = true },
    DiagnosticUnderlineWarn = { sp = c.orange, undercurl = true },
    DiagnosticUnderlineInfo = { sp = c.cyan, undercurl = true },
    DiagnosticUnderlineHint = { sp = c.purple, undercurl = true },
    DiagnosticUnderlineOk = { sp = c.green, undercurl = true },
    DiagnosticUnnecessary = { fg = c.comment },
    DiagnosticDeprecated = { strikethrough = true },

    -- LSP
    LspReferenceText = { bg = c.current_line },
    LspReferenceRead = { link = "LspReferenceText" },
    LspReferenceWrite = { link = "LspReferenceText" },
    LspReferenceTarget = { link = "LspReferenceText" },
    LspInlayHint = { fg = c.comment, bg = c.bg_dark, italic = true },
    LspCodeLens = { fg = c.comment },
    LspCodeLensSeparator = { link = "LspCodeLens" },
    LspSignatureActiveParameter = { fg = c.orange, bold = true },

    -- Treesitter (built into Neovim)
    ["@variable"] = { fg = c.fg },
    ["@variable.builtin"] = { fg = c.purple, italic = true },
    ["@variable.parameter"] = { fg = c.orange, italic = true },
    ["@variable.member"] = { fg = c.fg },
    ["@constant"] = { link = "Constant" },
    ["@constant.builtin"] = { fg = c.purple },
    ["@module"] = { fg = c.cyan },
    ["@label"] = { fg = c.pink },
    ["@string"] = { link = "String" },
    ["@string.escape"] = { fg = c.pink },
    ["@string.regexp"] = { fg = c.red },
    ["@string.special"] = { fg = c.pink },
    ["@string.special.url"] = { fg = c.cyan, underline = true },
    ["@character"] = { link = "Character" },
    ["@number"] = { link = "Number" },
    ["@boolean"] = { link = "Boolean" },
    ["@type"] = { link = "Type" },
    ["@type.builtin"] = { fg = c.cyan, italic = true },
    ["@attribute"] = { fg = c.green, italic = true },
    ["@property"] = { fg = c.fg },
    ["@function"] = { link = "Function" },
    ["@function.builtin"] = { fg = c.cyan },
    ["@function.macro"] = { fg = c.pink },
    ["@constructor"] = { fg = c.cyan },
    ["@operator"] = { link = "Operator" },
    ["@keyword"] = { link = "Keyword" },
    ["@punctuation"] = { fg = c.fg },
    ["@punctuation.special"] = { fg = c.pink },
    ["@comment"] = { link = "Comment" },
    ["@comment.error"] = { fg = c.bg, bg = c.red, bold = true },
    ["@comment.warning"] = { fg = c.bg, bg = c.orange, bold = true },
    ["@comment.todo"] = { link = "Todo" },
    ["@comment.note"] = { fg = c.bg, bg = c.cyan, bold = true },
    ["@markup.heading"] = { fg = c.purple, bold = true },
    -- Help files draw these "===" and "---" lines as an underline only
    ["@markup.heading.1.delimiter.vimdoc"] = {
      fg = c.bg,
      bg = c.bg,
      sp = c.comment,
      underdouble = true,
      nocombine = true,
    },
    ["@markup.heading.2.delimiter.vimdoc"] = {
      fg = c.bg,
      bg = c.bg,
      sp = c.comment,
      underline = true,
      nocombine = true,
    },
    ["@markup.strong"] = { fg = c.orange, bold = true },
    ["@markup.italic"] = { fg = c.yellow, italic = true },
    ["@markup.strikethrough"] = { strikethrough = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.quote"] = { fg = c.yellow, italic = true },
    ["@markup.link"] = { fg = c.pink },
    ["@markup.link.url"] = { fg = c.cyan, underline = true },
    ["@markup.raw"] = { fg = c.green },
    ["@markup.list"] = { fg = c.cyan },
    ["@diff.plus"] = { link = "Added" },
    ["@diff.minus"] = { link = "Removed" },
    ["@diff.delta"] = { link = "Changed" },
    ["@tag"] = { fg = c.pink },
    ["@tag.attribute"] = { fg = c.green, italic = true },
    ["@tag.delimiter"] = { fg = c.fg },

    -- LSP semantic tokens
    -- Cleared so the more specific treesitter captures show through
    ["@lsp.type.variable"] = {},
    ["@lsp.type.macro"] = { link = "@function.macro" },
    ["@lsp.type.modifier"] = { link = "@keyword" },
    ["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" },
    ["@lsp.typemod.variable.defaultLibrary"] = { link = "@variable.builtin" },
    ["@lsp.type.parameter"] = { link = "@variable.parameter" },
    ["@lsp.type.namespace"] = { link = "@module" },
    ["@lsp.type.enumMember"] = { link = "@constant" },
    ["@lsp.mod.deprecated"] = { strikethrough = true },

    -- nvim-treesitter captures whose Neovim default (often a link to Special)
    -- or parent capture isn't the Dracula colour
    ["@variable.parameter.builtin"] = { link = "@variable.parameter" },
    ["@module.builtin"] = { fg = c.cyan, italic = true },
    ["@attribute.builtin"] = { link = "@attribute" },
    ["@string.special.symbol"] = { fg = c.purple },
    ["@markup.math"] = { fg = c.purple },
  }
end

---@param c table<string, string> the palette
---@return table<string, vim.api.keyset.highlight>
local function mini_icons_groups(c)
  return {
    MiniIconsAzure = { fg = c.bright_cyan },
    MiniIconsBlue = { fg = c.bright_blue },
    MiniIconsCyan = { fg = c.cyan },
    MiniIconsGreen = { fg = c.green },
    MiniIconsGrey = { fg = c.comment },
    MiniIconsOrange = { fg = c.orange },
    MiniIconsPurple = { fg = c.purple },
    MiniIconsRed = { fg = c.red },
    MiniIconsYellow = { fg = c.yellow },
  }
end

---@param c table<string, string> the palette
---@return table<string, vim.api.keyset.highlight>
local function mini_statusline_groups(c)
  return {
    MiniStatuslineModeNormal = { fg = c.bg, bg = c.purple, bold = true },
    MiniStatuslineModeInsert = { fg = c.bg, bg = c.green, bold = true },
    MiniStatuslineModeVisual = { fg = c.bg, bg = c.yellow, bold = true },
    MiniStatuslineModeReplace = { fg = c.bg, bg = c.red, bold = true },
    MiniStatuslineModeCommand = { fg = c.bg, bg = c.orange, bold = true },
    MiniStatuslineModeOther = { fg = c.bg, bg = c.cyan, bold = true },
    MiniStatuslineDevinfo = { fg = c.fg, bg = c.current_line },
    MiniStatuslineFilename = { fg = c.fg, bg = c.bg_dark },
    MiniStatuslineFileinfo = { link = "MiniStatuslineDevinfo" },
    MiniStatuslineInactive = { fg = c.comment, bg = c.bg_dark },
  }
end

---@param c table<string, string> the palette
---@return table<string, vim.api.keyset.highlight>
local function harpoon_groups(c)
  return {
    HarpoonNormal = { fg = c.fg, bg = c.bg_dark },
    HarpoonBorder = { fg = c.comment, bg = c.bg_dark },
    HarpoonTitle = { fg = c.purple, bg = c.bg_dark, bold = true },
    HarpoonCurrentFile = { fg = c.green, bold = true },
  }
end

---@param c table<string, string> the palette
---@return table<string, vim.api.keyset.highlight>
local function fzf_lua_groups(c)
  return {
    FzfLuaNormal = { fg = c.fg, bg = c.bg_dark },
    FzfLuaBorder = { fg = c.comment, bg = c.bg_dark },
    FzfLuaTitle = { fg = c.purple, bg = c.bg_dark, bold = true },
    FzfLuaHeaderBind = { fg = c.yellow },
    FzfLuaHeaderText = { fg = c.red },
    FzfLuaPathColNr = { fg = c.cyan },
    FzfLuaPathLineNr = { fg = c.green },
    FzfLuaLivePrompt = { fg = c.pink },
    FzfLuaLiveSym = { fg = c.pink },
    FzfLuaBufNr = { fg = c.yellow },
    FzfLuaBufFlagCur = { fg = c.red },
    FzfLuaBufFlagAlt = { fg = c.cyan },
    FzfLuaTabTitle = { fg = c.cyan, bold = true },
    FzfLuaTabMarker = { fg = c.yellow, bold = true },
  }
end

local plugins = {
  {
    option = "mini_icons",
    module = "mini.icons",
    groups = mini_icons_groups,
  },
  {
    option = "mini_statusline",
    module = "mini.statusline",
    groups = mini_statusline_groups,
  },
  { option = "harpoon", module = "harpoon", groups = harpoon_groups },
  { option = "fzf_lua", module = "fzf-lua", groups = fzf_lua_groups },
}

---@param spec table<string, vim.api.keyset.highlight>
local function apply(spec)
  for name, hl in pairs(spec) do
    vim.api.nvim_set_hl(0, name, hl)
  end
end

function M.load()
  if vim.g.colors_name then
    vim.cmd.highlight("clear")
  end
  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = "dracula"

  local c = require("dracula.palette")
  apply(groups(c))

  for _, plugin in ipairs(plugins) do
    if options[plugin.option] then
      if pcall(require, plugin.module) then
        apply(plugin.groups(c))
      else
        vim.notify(
          ("dracula: %s is enabled but %s is not installed"):format(
            plugin.option,
            plugin.module
          ),
          vim.log.levels.WARN
        )
      end
    end
  end

  -- stylua: ignore
  local terminal = {
    c.bg_dark, c.red, c.green, c.yellow, c.purple, c.pink, c.cyan, c.fg,
    c.comment, c.bright_red, c.bright_green, c.bright_yellow,
    c.bright_blue, c.bright_magenta, c.bright_cyan, c.bright_white,
  }
  for i, color in ipairs(terminal) do
    vim.g["terminal_color_" .. (i - 1)] = color
  end
end

return M
