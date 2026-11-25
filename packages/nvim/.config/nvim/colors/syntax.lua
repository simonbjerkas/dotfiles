vim.cmd 'hi clear'
if vim.fn.exists 'syntax_on' == 1 then
  vim.cmd 'syntax reset'
end

vim.o.termguicolors = true
vim.g.colors_name = 'syntax'

local hi = function(name, opts)
  vim.api.nvim_set_hl(0, name, opts)
end

-- Palette reference: https://github.com/syntaxfm/vscode-theme
local c = {
  bg = '#000000',
  bg_float = '#0c0c0c',
  border = '#1d1d1d',
  fg = '#d4d4d4',
  white = '#ffffff',
  comment = '#515151',
  muted = '#9a9a9a',
  gold = '#fabf46',
  cyan = '#6dfff8',
  green = '#cdff5c',
  red = '#eb5757',
  pink = '#cf256d',
}

-- UI: translucent VS Code colors are composited over the black background.
hi('Normal', { fg = c.fg, bg = c.bg })
hi('NormalFloat', { fg = c.white, bg = c.bg })
hi('FloatBorder', { fg = c.border, bg = c.bg })
hi('Cursor', { fg = c.bg, bg = c.white })
hi('CursorLine', { bg = '#0a0a0a' })
hi('CursorLineNr', { fg = '#e2e2e2' })
hi('LineNr', { fg = '#404040' })
hi('SignColumn', { bg = c.bg })
hi('EndOfBuffer', { fg = c.bg })
hi('VertSplit', { link = 'WinSeparator' })
hi('WinSeparator', { fg = c.border })
hi('StatusLine', { fg = c.fg, bg = c.bg_float })
hi('StatusLineNC', { fg = c.comment, bg = c.bg_float })
hi('Pmenu', { link = 'NormalFloat' })
hi('PmenuSel', { fg = c.white, bg = '#493714' })
hi('Visual', { bg = '#2f240d' })
hi('Search', { bg = '#4e1f00' })
hi('IncSearch', { bg = '#515c6a' })
hi('CurSearch', { link = 'IncSearch' })
hi('MatchParen', { bg = '#000a00', sp = '#888888', underline = true })
hi('ColorColumn', { bg = c.bg_float })
hi('Folded', { fg = c.fg, bg = '#0b1824' })
hi('Directory', { fg = c.cyan })
hi('ErrorMsg', { fg = c.red, bold = true })
hi('WarningMsg', { fg = c.gold, bold = true })
hi('QuickFixLine', { link = 'CursorLine' })
hi('Conceal', { fg = c.comment })
hi('NonText', { fg = c.comment })
hi('SpecialKey', { fg = c.comment })

-- Core Syntax
hi('Comment', { fg = c.comment, italic = true })
hi('Constant', { fg = c.pink })
hi('String', { fg = c.green })
hi('Character', { link = 'String' })
hi('Number', { link = 'Constant' })
hi('Boolean', { link = 'Constant' })
hi('Float', { link = 'Number' })
hi('Identifier', { fg = c.white })
hi('Function', { fg = c.gold })
hi('Statement', { fg = c.cyan })
hi('Conditional', { fg = c.red })
hi('Repeat', { link = 'Conditional' })
hi('Label', { fg = c.cyan })
hi('Operator', { fg = c.fg })
hi('Keyword', { link = 'Statement' })
hi('Exception', { link = 'Conditional' })
hi('PreProc', { fg = c.red })
hi('Include', { fg = c.gold })
hi('Define', { link = 'PreProc' })
hi('Macro', { link = 'Function' })
hi('PreCondit', { link = 'PreProc' })
hi('Type', { fg = c.cyan })
hi('StorageClass', { fg = c.red })
hi('Structure', { link = 'Type' })
hi('Typedef', { link = 'Type' })
hi('Special', { fg = c.cyan })
hi('SpecialChar', { link = 'Special' })
hi('Tag', { fg = c.gold })
hi('Delimiter', { fg = c.fg })
hi('SpecialComment', { link = 'Comment' })
hi('Debug', { fg = c.red })
hi('Underlined', { fg = c.gold, underline = true })
hi('Bold', { bold = true })
hi('Italic', { italic = true })
hi('Error', { fg = c.red })
hi('Todo', { fg = c.bg, bg = c.gold, bold = true })

-- Diagnostics
hi('DiagnosticError', { fg = c.red })
hi('DiagnosticWarn', { fg = c.gold })
hi('DiagnosticInfo', { fg = c.cyan })
hi('DiagnosticHint', { fg = c.green })
hi('DiagnosticUnderlineError', { undercurl = true, sp = c.red })
hi('DiagnosticUnderlineWarn', { undercurl = true, sp = c.gold })
hi('DiagnosticUnderlineInfo', { undercurl = true, sp = c.cyan })
hi('DiagnosticUnderlineHint', { undercurl = true, sp = c.green })

-- Treesitter — Variables
hi('@variable', { link = 'Identifier' })
hi('@variable.builtin', { fg = c.cyan })
hi('@variable.parameter', { fg = c.fg, italic = true })
hi('@variable.member', { link = '@property' })
hi('@property', { link = 'Identifier' })
hi('@field', { link = '@property' })

-- Treesitter — Functions
hi('@function', { link = 'Function' })
hi('@function.builtin', { fg = c.cyan })
hi('@function.call', { link = '@function' })
hi('@function.method', { link = '@function' })
hi('@function.method.call', { link = '@function.method' })
hi('@constructor', { link = 'Type' })
hi('@method', { link = '@function.method' })

-- Treesitter — Keywords
hi('@keyword', { link = 'Keyword' })
hi('@keyword.function', { link = 'StorageClass' })
hi('@keyword.return', { link = 'Conditional' })
hi('@keyword.conditional', { link = 'Conditional' })
hi('@keyword.repeat', { link = 'Repeat' })
hi('@keyword.exception', { link = 'Exception' })
hi('@keyword.operator', { link = 'Operator' })
hi('@keyword.modifier', { link = 'StorageClass' })
hi('@keyword.type', { link = 'StorageClass' })
hi('@keyword.import', { link = 'Include' })
hi('@keyword.export', { link = 'Conditional' })
hi('@conditional', { link = '@keyword.conditional' })
hi('@repeat', { link = '@keyword.repeat' })
hi('@operator', { link = 'Operator' })

-- Treesitter — Types
hi('@type', { link = 'Type' })
hi('@type.builtin', { link = '@type' })
hi('@type.definition', { link = '@type' })
hi('@type.qualifier', { link = 'StorageClass' })

-- Treesitter — Constants
hi('@constant', { link = 'Constant' })
hi('@constant.builtin', { link = '@constant' })
hi('@constant.macro', { link = '@constant' })

-- Treesitter — Strings
hi('@string', { link = 'String' })
hi('@string.escape', { link = 'SpecialChar' })
hi('@string.regexp', { fg = c.cyan })
hi('@string.regex', { link = '@string.regexp' })
hi('@string.special', { link = '@string' })
hi('@character', { link = 'Character' })
hi('@number', { link = 'Number' })
hi('@boolean', { link = 'Boolean' })

-- Treesitter — Modules / Labels / Comments
hi('@module', { link = 'Type' })
hi('@module.builtin', { link = '@module' })
hi('@label', { link = 'Label' })
hi('@comment', { link = 'Comment' })

-- Treesitter — Punctuation
hi('@punctuation', { link = 'Delimiter' })
hi('@punctuation.bracket', { link = '@punctuation' })
hi('@punctuation.delimiter', { link = '@punctuation' })
hi('@punctuation.special', { fg = c.green })

-- Treesitter — Tags (HTML/JSX/TSX)
hi('@tag', { link = 'Tag' })
hi('@tag.builtin', { link = '@tag' })
hi('@tag.attribute', { fg = c.pink })
hi('@tag.delimiter', { link = 'Delimiter' })
hi('@attribute', { link = '@tag.attribute' })

-- Treesitter — Markup (Markdown)
hi('@markup.heading', { fg = c.white, bold = true })
hi('@markup.italic', { fg = c.red, italic = true })
hi('@markup.link', { fg = c.gold })
hi('@markup.link.url', { fg = c.red, underline = true })
hi('@markup.raw', { link = 'String' })
hi('@markup.list', { fg = c.white })
hi('@markup.strong', { fg = c.pink, bold = true })

-- LSP Semantic Tokens — Base
hi('@lsp.type.macro', { link = 'Macro' })
hi('@lsp.type.enum', { link = '@type' })
hi('@lsp.type.enumMember', { fg = c.cyan })
hi('@lsp.type.struct', { link = '@type' })
hi('@lsp.type.type', { link = '@type' })
hi('@lsp.type.typeParameter', { link = '@type' })
hi('@lsp.type.parameter', { link = '@variable.parameter' })
hi('@lsp.type.property', { link = '@property' })
hi('@lsp.type.variable', { link = '@variable' })
hi('@lsp.type.function', { link = '@function' })
hi('@lsp.type.method', { link = '@function.method' })
hi('@lsp.type.namespace', { link = '@module' })
hi('@lsp.type.interface', { link = '@type' })
hi('@lsp.type.class', { link = '@type' })
hi('@lsp.type.typeAlias', { link = '@type' })
hi('@lsp.type.decorator', { link = '@attribute' })
hi('@lsp.type.selfKeyword', { link = '@variable.builtin' })
hi('@lsp.type.selfParameter', { link = '@variable.builtin' })
hi('@lsp.type.clsParameter', { link = '@variable.builtin' })
hi('@lsp.type.builtinType', { link = '@type.builtin' })
hi('@lsp.type.lifetime', { fg = c.cyan })
hi('@lsp.type.string', { link = '@string' })
hi('@lsp.type.number', { link = '@number' })
hi('@lsp.type.boolean', { link = '@boolean' })
hi('@lsp.type.keyword', { link = '@keyword' })
hi('@lsp.type.operator', { link = '@operator' })
hi('@lsp.type.comment', { link = '@comment' })

-- LSP Semantic Token Modifiers
hi('@lsp.typemod.keyword.controlFlow', { link = '@keyword.conditional' })
hi('@lsp.typemod.variable.constant', { link = '@constant' })
hi('@lsp.typemod.variable.defaultLibrary', { link = '@variable.builtin' })
hi('@lsp.typemod.function.defaultLibrary', { link = '@function.builtin' })

-- Plugin UI — Blink.cmp
hi('BlinkCmpLabel', { fg = c.white })
hi('BlinkCmpLabelDeprecated', { fg = c.comment, strikethrough = true })
hi('BlinkCmpLabelMatch', { fg = c.cyan, bold = true })
hi('BlinkCmpMenu', { link = 'Pmenu' })
hi('BlinkCmpMenuBorder', { link = 'FloatBorder' })
hi('BlinkCmpDoc', { link = 'NormalFloat' })
hi('BlinkCmpDocBorder', { link = 'FloatBorder' })
hi('BlinkCmpScrollBarThumb', { bg = c.gold })
hi('BlinkCmpScrollBarGutter', { bg = c.bg_float })
hi('BlinkCmpKindFunction', { link = '@function' })
hi('BlinkCmpKindMethod', { link = '@function.method' })
hi('BlinkCmpKindConstructor', { link = '@constructor' })
hi('BlinkCmpKindKeyword', { link = '@keyword' })
hi('BlinkCmpKindVariable', { link = '@variable' })
hi('BlinkCmpKindField', { link = '@variable.member' })
hi('BlinkCmpKindProperty', { link = '@property' })
hi('BlinkCmpKindClass', { link = '@type' })
hi('BlinkCmpKindInterface', { link = '@type' })
hi('BlinkCmpKindEnum', { link = '@type' })
hi('BlinkCmpKindEnumMember', { link = '@lsp.type.enumMember' })
hi('BlinkCmpKindStruct', { link = '@type' })
hi('BlinkCmpKindModule', { link = '@module' })
hi('BlinkCmpKindSnippet', { fg = c.gold })
hi('BlinkCmpKindText', { link = '@string' })
hi('BlinkCmpKindValue', { link = '@constant' })
hi('BlinkCmpKindColor', { fg = c.green })
hi('BlinkCmpKindUnit', { link = '@number' })
hi('BlinkCmpKindReference', { fg = c.cyan })

-- Plugin UI — Telescope
hi('TelescopeNormal', { fg = c.fg, bg = c.bg_float })
hi('TelescopeBorder', { fg = c.gold, bg = c.bg_float })
hi('TelescopePromptBorder', { link = 'TelescopeBorder' })
hi('TelescopeResultsBorder', { link = 'TelescopeBorder' })
hi('TelescopePreviewBorder', { link = 'TelescopeBorder' })
hi('TelescopeSelection', { fg = c.bg, bg = c.gold, bold = true })
hi('TelescopeSelectionCaret', { fg = c.gold })
hi('TelescopeMatching', { fg = c.cyan, bold = true })
hi('TelescopePromptPrefix', { fg = c.gold })
hi('TelescopePromptTitle', { fg = c.bg, bg = c.gold })
hi('TelescopeResultsTitle', { link = 'TelescopePromptTitle' })
hi('TelescopePreviewTitle', { link = 'TelescopePromptTitle' })

-- Plugin UI — Oil
hi('OilDir', { fg = c.cyan, bold = true })
hi('OilFile', { fg = c.fg })
hi('OilLink', { fg = c.gold })
hi('OilLinkTarget', { fg = c.comment })
hi('OilCopy', { fg = c.green })
hi('OilMove', { fg = c.gold })
hi('OilDelete', { fg = c.red })
hi('OilCreate', { fg = c.green })
hi('OilChange', { fg = c.gold })

-- Plugin UI — Gitsigns
hi('GitSignsAdd', { fg = c.green })
hi('GitSignsChange', { fg = c.gold })
hi('GitSignsDelete', { fg = c.red })

-- Plugin UI — LSP
hi('LspInlayHint', { link = 'Comment' })
hi('LspReferenceText', { bg = '#3f3f3f' })
hi('LspReferenceRead', { link = 'LspReferenceText' })
hi('LspReferenceWrite', { bg = '#003552' })

-- Plugin UI — Trouble
hi('TroubleNormal', { link = 'Normal' })
hi('TroubleCount', { fg = c.gold, bold = true })
hi('TroubleSource', { fg = c.comment })
hi('TroubleCode', { fg = c.muted })

-- Language Fallback — HTML
hi('htmlTag', { link = 'Delimiter' })
hi('htmlTagName', { link = 'Tag' })
hi('htmlArg', { link = '@tag.attribute' })
hi('htmlString', { link = 'String' })
hi('htmlEndTag', { link = 'Delimiter' })
hi('htmlSpecialChar', { link = 'Identifier' })
hi('htmlLink', { link = 'Underlined' })
hi('htmlBold', { link = 'Bold' })
hi('htmlItalic', { link = 'Italic' })

-- Language Fallback — CSS
hi('cssTagName', { link = 'Tag' })
hi('cssClassName', { fg = c.pink })
hi('cssIdentifier', { fg = c.gold })
hi('cssPseudoClass', { fg = c.cyan })
hi('cssPseudoClassId', { link = 'cssPseudoClass' })
hi('cssProp', { fg = c.cyan })
hi('cssValueLength', { link = 'Number' })
hi('cssValueInteger', { link = 'Number' })
hi('cssValueNumber', { link = 'Number' })
hi('cssColor', { fg = c.cyan })
hi('cssStringQ', { link = 'String' })
hi('cssStringQQ', { link = 'String' })
hi('cssUnitDecorators', { fg = c.cyan })
hi('cssImportant', { fg = c.red, bold = true })
hi('cssBraces', { link = 'Delimiter' })
hi('cssSelectorOp', { fg = c.cyan })
hi('cssAttrRegion', { link = '@tag.attribute' })
hi('cssMediaProp', { link = 'cssProp' })
hi('cssAnimationProp', { link = 'cssProp' })
hi('cssTransitionProp', { link = 'cssProp' })

-- Language Fallback — JSON
hi('jsonKeyword', { link = '@property' })
hi('jsonString', { link = 'String' })
hi('jsonNumber', { link = 'Number' })
hi('jsonBoolean', { link = 'Boolean' })
hi('jsonNull', { link = 'Constant' })
hi('jsonBraces', { link = 'Delimiter' })
hi('jsonQuote', { link = 'Identifier' })

-- Language Fallback — TOML
hi('tomlKey', { link = '@property' })
hi('tomlTable', { fg = c.cyan, bold = true })
hi('tomlTableArray', { link = 'tomlTable' })
hi('tomlString', { link = 'String' })
hi('tomlInteger', { link = 'Number' })
hi('tomlFloat', { link = 'Float' })
hi('tomlBoolean', { link = 'Boolean' })
hi('tomlDate', { link = 'Constant' })
hi('tomlComment', { link = 'Comment' })

-- Language Fallback — Rust
hi('Trait', { link = 'Type' })
hi('rustAttribute', { link = '@attribute' })
hi('rustDerive', { link = 'Trait' })
hi('rustLifetime', { link = '@lsp.type.lifetime' })
hi('rustMacro', { link = 'Macro' })
