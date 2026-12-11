local M = {}

local result = {}

local function reloadTheme()
    package.loaded["intellij.my_palette"] = nil
    package.loaded["intellij.matugen"] = nil

    local colors = require("intellij.my_palette")
    local matugen_colors = require("intellij.matugen")
    -- Lualine
    -- local lualine_theme = {
    -- normal = {
    --   a = { bg = colors.gray, fg = colors.black, gui = "bold" },
    --   b = { bg = colors.lightgray, fg = colors.white },
    --   c = { bg = colors.darkgray, fg = colors.gray },
    -- },
    -- insert = {
    --   a = { bg = colors.blue, fg = colors.black, gui = "bold" },
    --   b = { bg = colors.lightgray, fg = colors.white },
    --   c = { bg = colors.lightgray, fg = colors.white },
    -- },
    -- visual = {
    --   a = { bg = colors.tag, fg = colors.black, gui = "bold" },
    --   b = { bg = colors.lightgray, fg = colors.white },
    --   c = { bg = colors.inactivegray, fg = colors.black },
    -- },
    -- replace = {
    --   a = { bg = colors.red, fg = colors.black, gui = "bold" },
    --   b = { bg = colors.lightgray, fg = colors.white },
    --   c = { bg = colors.black, fg = colors.white },
    -- },
    -- command = {
    --   a = { bg = colors.green, fg = colors.black, gui = "bold" },
    --   b = { bg = colors.lightgray, fg = colors.white },
    --   c = { bg = colors.inactivegray, fg = colors.black },
    -- },
    -- inactive = {
    --   a = { bg = colors.darkgray, fg = colors.gray, gui = "bold" },
    --   b = { bg = colors.darkgray, fg = colors.gray },
    --   c = { bg = colors.darkgray, fg = colors.gray },
    -- },
    -- }
    local lualine_theme = require("lualine.themes.tomorrow_night")
    lualine_theme.normal.a.bg = matugen_colors.mPrimary
    lualine_theme.normal.b.bg = matugen_colors.mOnSecondary
    lualine_theme.normal.b.fg = matugen_colors.mSecondary
    lualine_theme.normal.c.bg = matugen_colors.mSurfaceVariant
    lualine_theme.normal.c.fg = matugen_colors.mTertiary

    require("lualine").setup({
        options = {
            theme = lualine_theme,
        },
    })
    result = {

        DiagnosticUnnecessary = { fg = colors.unused_code },

        ["@punctuation.bracket"] = { fg = matugen_colors.mPrimary },
        ["@punctuation.delimiter"] = { fg = matugen_colors.mPrimary },
        ["@punctuation.special"] = { fg = matugen_colors.mPrimary },
        ["@operator"] = { fg = colors.text },
        ["@variable.builtin"] = { fg = colors.keyword },

        -- XML
        ["@tag.xml"] = { fg = colors.tag },
        ["@tag.delimiter.xml"] = { fg = colors.tag },

        -- Angular
        ["@tag.angular"] = { fg = colors.tag },
        ["@tag.attribute.angular"] = { fg = colors.text },
        ["@tag.delimiter.angular"] = { fg = colors.tag },
        ["@keyword.angular"] = { fg = colors.keyword },
        ["@property.angular"] = { fg = colors.class_name },
        ["@boolean.angular"] = { fg = colors.keyword },
        ["@variable.angular"] = { fg = colors.variable },
        ["@punctuation.delimiter.angular"] = { fg = colors.text },
        ["@punctuation.bracket.angular"] = { fg = colors.text },
        ["@punctuation.special.angular"] = { fg = colors.text },
        ["@variable.builtin.angular"] = { fg = colors.variable },
        -- ["@string.angular"] = { fg = colors.string },
        ["@nospell.angular"] = { link = 0 },

        -- HTML
        ["@spell.html"] = { link = 0 },
        ["@tag.html"] = { fg = colors.tag },
        ["@tag.attribute.html"] = { fg = colors.variable },
        ["@tag.delimiter.html"] = { fg = colors.tag },
        ["@comment.html"] = { link = "Comment" },

        -- JavaScript
        ["@keyword.repeat.javascript"] = { fg = colors.keyword },
        ["@keyword.conditional.javascript"] = { fg = colors.keyword },
        ["@keyword.function.javascript"] = { link = "Function" },
        ["@variable.member.javascript"] = { fg = colors.variable },
        ["@variable.javascript"] = { fg = colors.variable },
        ["@variable.parameter.javascript"] = { fg = colors.text },

        -- Typescript
        ["@lsp.type.class.typescript"] = { link = 0 },
        ["@lsp.typemod.class.typescript"] = { link = 0 },

        ["@attribute.typescript"] = { fg = colors.decorator },
        ["@constant.builtin.typescript"] = { fg = colors.keyword },
        ["@constructor.typescript"] = { fg = colors.class_name },
        ["@keyword.conditional.typescript"] = { fg = colors.keyword },
        ["@keyword.exception.typescript"] = { fg = colors.keyword },
        ["@keyword.import.typescript"] = { fg = colors.keyword },
        ["@keyword.modifier.typescript"] = { fg = colors.keyword },
        ["@keyword.return.typescript"] = { fg = colors.keyword },
        ["@keyword.operator.typescript"] = { fg = colors.keyword },
        ["@keyword.repeat.typescript"] = { fg = colors.keyword },
        ["@keyword.typescript"] = { fg = colors.keyword },
        ["@keyword.type.typescript"] = { fg = colors.keyword },
        ["@lsp.type.parameter.typescript"] = { fg = colors.text },
        ["@lsp.type.function.typescript"] = { fg = colors.cyan },
        ["@lsp.type.property.typescript"] = { fg = colors.variable },
        ["@lsp.type.interface.typescript"] = { fg = colors.text },
        ["@lsp.type.type.typescript"] = { link = 0 },
        ["@lsp.typemod.parameter.declaration.typescript"] = { fg = colors.text },
        ["@lsp.typemod.class.declaration.typescript"] = { fg = colors.class_name },
        ["@lsp.typemod.property.declaration.typescript"] = { fg = colors.variable },

        ["@lsp.typemod.member.declaration.typescript"] = { fg = colors.class_name },
        ["@operator.typescript"] = { fg = colors.text },
        -- ["@punctuation.bracket.typescript"] = { fg = colors.text },
        ["@punctuation.delimiter.typescript"] = { fg = colors.text },
        ["@punctuation.special.typescript"] = { fg = colors.text },
        ["@type.typescript"] = { fg = colors.text },
        ["@type.builtin.typescript"] = { fg = colors.keyword },
        ["@variable.builtin.typescript"] = { fg = colors.keyword },
        ["@variable.member.typescript"] = { fg = colors.variable },
        ["@variable.parameter.typescript"] = { fg = colors.text },

        -- Java
        JavaType = { fg = colors.keyword },
        javaParenT = { fg = colors.test },
        JavaTypeDef = { fg = colors.keyword },
        JavaRepeat = { fg = colors.keyword },
        JavaStatement = { fg = colors.keyword },
        JavaConditional = { fg = colors.keyword },
        JavaAnnotation = { fg = colors.decorator },
        JavaOperator = { fg = colors.keyword },
        JavaCommentTitle = { link = "Comment" },
        ["@attribute.java"] = { fg = colors.decorator },
        ["@variable.member.java"] = { fg = colors.variable },
        ["@variable.builtin.java"] = { fg = colors.keyword },
        ["@variable.parameter.java"] = { fg = "#f4c990" },
        ["@type.builtin.java"] = { fg = colors.keyword },
        ["@keyword"] = { fg = colors.keyword },
        ["@keyword.conditional.java"] = { fg = colors.keyword },
        ["@keyword.import.java"] = { fg = colors.keyword },
        ["@keyword.repeat.java"] = { fg = colors.keyword },
        ["@keyword.exception.java"] = { fg = colors.keyword },
        ["@keyword.operator.java"] = { fg = colors.keyword },
        ["@operator.java"] = { fg = colors.text },
        ["@keyword.java"] = { fg = colors.keyword },
        ["@lsp.type.property.java"] = { fg = colors.variable },
        -- ["@lsp.type.parameter.java"] = { fg = "#ffc777" },
        ["@lsp.type.parameter.java"] = { fg = "#f4c990" },
        ["@lsp.type.typeParameter.java"] = { fg = "#16BAAC" },
        ["@lsp.type.method.java"] = { fg = colors.class_name },
        ["@lsp.type.class.java"] = { fg = colors.text },
        ["@lsp.type.interface.java"] = { fg = colors.class_name },
        ["@lsp.type.record.java"] = { link = "@lsp.type.class.java" },
        ["@lsp.type.namespace.java"] = { fg = colors.text },
        ["@lsp.typemod.namespace.importDeclaration.java"] = { fg = colors.text },
        ["@character.special.java"] = { fg = colors.text },
        ["@lsp.mod.importDeclaration.java"] = { fg = colors.text },
        ["@punctuation.delimiter.java"] = { fg = colors.text },
        ["@function.builtin.java"] = { fg = colors.keyword },

        -- Kotlin
        ["@constructor.kotlin"] = { fg = colors.keyword },
        ["@function.builtin.kotlin"] = { fg = colors.keyword },
        ["@keyword.conditional.kotlin"] = { fg = colors.keyword },
        ["@keyword.repeat.kotlin"] = { fg = colors.keyword },
        ["@keyword.exception.kotlin"] = { fg = colors.keyword },
        ["@keyword.function.kotlin"] = { fg = colors.keyword },
        ["@keyword.import.kotlin"] = { fg = colors.keyword },
        ["@lsp.type.namespace.kotlin"] = { fg = colors.text },
        ["@lsp.type.class.kotlin"] = { fg = colors.text },
        ["@lsp.type.property.kotlin"] = { fg = colors.variable },
        ["@lsp.typemod.class.defaultLibrary.kotlin"] = { fg = colors.text },

        -- ["@lsp.typemod.parameter.declat"] = { fg = colors.class_name },

        JavaBlockOther = { fg = colors.test },
        -- Dashbord
        -- SnacksDashboardNormal = { bg = colors.bg },
        -- SnacksDashboardDesc = { fg = "#86e1fc" },
        -- SnacksDashboardHeader = { fg = colors.title },
        -- SnacksDashboardFile = { fg = colors.title },
        -- SnacksDashboardDir = { fg = "#545c7e" },
        -- SnacksDashboardIcon = { fg = "#65bcff" },
        -- SnacksDashboardTitle = { fg = "#82aaff", bold = true },
        --

        -- Dart
        ["@lsp.type.annotation.dart"] = { fg = colors.decorator },
        ["@lsp.typemod.property.annotation.dart"] = { fg = colors.decorator },
        ["@lsp.type.property.dart"] = { fg = colors.variable },
        ["@lsp.mod.label.dart"] = { fg = colors.label },
        -- ["@lsp.typemod.class.dart"] = { fg = colors.test },

        -- C/C++
        cConditional = { fg = colors.keyword },
        cParen = { fg = matugen_colors.mPrimary },
        cBlock = { fg = matugen_colors.mPrimary },
        cRepeat = { fg = colors.keyword },
        cStatement = { fg = colors.keyword },

        -- General LSP
        Comment = { fg = "#7A7E85", italic = true },
        String = { fg = colors.string },
        Keyword = { fg = colors.keyword },
        Statement = { bold = false },

        -- Typescript
        typescriptResponseProp = { link = 0 },
        typescriptDOMStorageMethod = { fg = colors.text },
        typescriptStatementKeyword = { fg = colors.keyword },
        typescriptMethoodAccessoor = { fg = colors.keyword },
        typescriptAccessibilityModifier = { fg = colors.keyword },
        typescriptDecorator = { fg = colors.decorator },
        typescriptMember = { fg = colors.variable },
        typescriptIdentifier = { fg = colors.keyword }, -- this.
        typescriptTypeReference = { fg = colors.text },
        typescriptProp = { fg = colors.test },
        typescriptClassBlock = { fg = colors.class_name },
        typescriptIndexExpr = { fg = colors.variable },
        typescriptSymbols = { fg = colors.text },
        typescriptParens = { fg = colors.text },
        typescriptExport = { fg = colors.keyword },
        typescriptImport = { fg = colors.keyword },
        typescriptInterfaceName = { fg = colors.text },
        typescriptPredefinedType = { fg = colors.keyword },

        -- Lua
        ["@keyword.conditional.lua"] = { fg = "#ff757f" },
        ["@keyword.repeat.lua"] = { fg = "#ff757f" },
        ["@module.builtin.lua"] = { fg = colors.title },
        ["@lsp.typemod.variable.defaultLibrary.lua"] = { fg = colors.title },

        -----------------
        ---- GENERAL ----
        -----------------
        Normal = { bg = matugen_colors.mSurface },
        NormalNC = { bg = matugen_colors.mSurface },
        CursorLine = { bg = matugen_colors.mOnSecondary },
        LineNrAbove = { fg = matugen_colors.mTertiary },
        lightCursor = { bg = "#ffffff" },
        darkCursor = { bg = "#999999" },
        -- CursorIM = { bg = "#ff0000" },
        CursorLineNr = { fg = matugen_colors.mPrimary, bold = true },
        LineNrBelow = { fg = matugen_colors.mTertiary },
        DiagnosticSignInfo = { fg = matugen_colors.mPrimary },
        FloatBorder = { fg = matugen_colors.mPrimary },
        Pmenu = { bg = matugen_colors.mSurface },
        NormalFloat = { bg = matugen_colors.mSurface },
        Title = { fg = matugen_colors.mPrimary },
        FloatTitle = { fg = matugen_colors.mPrimary, bg = matugen_colors.mSurface },
        Directory = { fg = matugen_colors.blue },
        Folded = { bg = matugen_colors.mSuface },
        Visual = { bg = matugen_colors.mOnSecondary },

        TabLine = { bg = matugen_colors.mSurfaceVariant },
        TabLineFill = { bg = matugen_colors.mSurface },
        TabLineSel = { bg = matugen_colors.mOnSurfaceVariant },

        SnacksIndentScope = { fg = matugen_colors.mPrimary },
        SnacksIndent = { fg = matugen_colors.mOnSecondary },

        -- Telescope
        TelescopeNormal = { bg = matugen_colors.mSurface },
        TelescopeBorder = { fg = matugen_colors.mPrimary, bg = matugen_colors.mSurface },
        TelescopePromptBorder = { fg = matugen_colors.mPrimary, bg = matugen_colors.mSurface },
        TelescopePromptTitle = { fg = matugen_colors.mPrimary, bg = matugen_colors.mSurface },

        -- Noice
        NoiceCmdlinePopupBorder = { fg = matugen_colors.mPrimary },
        NoiceCmdlinePopupBorderLua = { fg = matugen_colors.mPrimary },
        NoiceMini = { bg = matugen_colors.mSurface },

        -- Snacks Dashbord
        SnacksDashboardNormal = { bg = matugen_colors.mSurface },
        SnacksDashboardDesc = { fg = matugen_colors.mPrimary },
        SnacksDashboardHeader = { fg = matugen_colors.mPrimary },
        SnacksDashboardFile = { fg = matugen_colors.mPrimary },
        SnacksDashboardDir = { fg = matugen_colors.mOutline },
        SnacksDashboardIcon = { fg = matugen_colors.mPrimary },
        SnacksDashboardKey = { fg = matugen_colors.mTertiary },
        SnacksDashboardTitle = { fg = matugen_colors.mPrimary, bold = true },
        SnacksDashboardSpecial = { fg = matugen_colors.mPrimary },
        SnacksDashboardFooter = { fg = matugen_colors.mPrimary },

        SnacksDiffContext = { bg = matugen_colors.mSurface },
        SnacksPickerCode = { bg = matugen_colors.mSurface },
        SnacksPickerSearch = { bg = matugen_colors.mSurface },
        SnacksPickerPickWin = { bg = matugen_colors.mSurface },
        SnacksPickerToggle = { bg = matugen_colors.mSurface },
        SnacksPickerPreviewCursorLine = { bg = matugen_colors.mSurface },
        SnacksPickerTree = { fg = matugen_colors.mOnSecondary },

        -- Snacks Picker ()
        SnacksPicker = { bg = matugen_colors.mSurface },
        SnacksPickerCmdBuiltin = { fg = colors.test },
        SnacksPickerCursorLine = { bg = matugen_colors.mOnSecondary },
        SnacksPickerInputBorder = { fg = matugen_colors.mPrimary, bg = matugen_colors.mSurface },
        SnacksPickerInputTitle = { fg = matugen_colors.mPrimary, bg = matugen_colors.mSurface },
        SnacksPickerListCursorLine = { bg = matugen_colors.mOnSecondary },
        SnacksPickerBorder = { fg = matugen_colors.mPrimary, bg = matugen_colors.mSurface },
        SnacksPickerIcon = { fg = matugen_colors.mPrimary },
        SnacksPickerToggleHidden = { fg = matugen_colors.mOnSurfaceVariant, bg = matugen_colors.mSurface },
        SnacksPickerToggleIgnored = { fg = matugen_colors.mOnSurfaceVariant, bg = matugen_colors.mSurface },
        SnacksPickerPrompt = { fg = matugen_colors.mPrimary, bg = matugen_colors.mSurface },
        -- SnacksPickerDir = { fg = colors.test, bg = matugen_colors.mSurface },
        SnacksPickerGitStatusModified = { link = "DiagnosticInfo" },

        -- Snacks Notifier
        SnacksNotifierInfo = { bg = matugen_colors.mSurface },
        SnacksNotifierBorderInfo = { fg = matugen_colors.mPrimary, bg = matugen_colors.mSurface },
        SnacksNotifierTitleInfo = { fg = matugen_colors.mPrimary, bg = matugen_colors.mSurface },

        SnacksNotifierWarn = { bg = matugen_colors.mSurface },
        SnacksNotifierBorderWarn = { fg = colors.warning, bg = matugen_colors.mSurface },
        SnacksNotifierTitleWarn = { fg = colors.warning, bg = matugen_colors.mSurface },

        SnacksNotifierError = { bg = matugen_colors.mSurface },
        SnacksNotifierBorderError = { fg = matugen_colors.mError, bg = matugen_colors.mSurface },
        SnacksNotifierTitleError = { fg = matugen_colors.mError, bg = matugen_colors.mSurface },

        SnacksNotifierTrace = { bg = matugen_colors.mSurface },
        SnacksNotifierBorderTrace = { fg = matugen_colors.mTertiary, bg = matugen_colors.mSurface },
        SnacksNotifierTitleTrace = { fg = matugen_colors.mTertiary, bg = matugen_colors.mSurface },

        NoicePopupmenu = { bg = colors.test, fg = colors.test },

        -- WhichKey
        WhichKey = { fg = matugen_colors.mTertiary, bg = matugen_colors.mSurface },
        WhichKeyBorder = { fg = matugen_colors.mPrimary, bg = matugen_colors.mSurface },
        WhichKeyNormal = { bg = matugen_colors.mSurface },
        WhichKeyDesc = { fg = matugen_colors.mTertiary, bg = matugen_colors.mSurface },
        WhichKeyIcon = { fg = matugen_colors.mTertiary, bg = matugen_colors.mSurface },
        WhichKeyValue = { fg = matugen_colors.mTertiary, bg = matugen_colors.mSurface },
        WhichKeyTitle = { fg = matugen_colors.mPrimary, bg = matugen_colors.mSurface },
        WhichKeyGroup = { bg = matugen_colors.mSurface },
        WhichKeySeparator = { fg = matugen_colors.mTertiary, bg = matugen_colors.mSurface },

        TroubleNormal = { link = "Normal" },

        ["@markup.raw.markdown_inline"] = { bg = matugen_colors.mOnSecondary },
        ["@markup.heading.1.markdown"] = { bg = matugen_colors.mOnSecondary },
        RenderMarkdownCode = { bg = matugen_colors.mOnSecondary },

        TodoSignFIX = { bg = matugen_colors.mSurface },
        TodoSignNOTE = { bg = matugen_colors.mSurface },
        TodoSignWARN = { bg = matugen_colors.mSurface },
        TodoSignPERF = { bg = matugen_colors.mSurface },
        TodoSignTEST = { bg = matugen_colors.mSurface },
        TodoSignHACK = { bg = matugen_colors.mSurface },
        TodoSignTODO = { bg = matugen_colors.mSurface },
        TodoFgTODO = { fg = matugen_colors.mPrimary },
        TodoBgTODO = { fg = matugen_colors.mSurface, bg = matugen_colors.mPrimary },
        MiniIconsRed = { fg = matugen_colors.red },
        MiniIconsGreen = { fg = matugen_colors.green },
        MiniIconsYellow = { fg = matugen_colors.yellow },
        MiniIconsBlue = { fg = matugen_colors.blue },
        MiniIconsCyan = { fg = matugen_colors.cyan },
        MiniIconsOrange = { fg = matugen_colors.red },
        MiniIconsAzure = { fg = matugen_colors.blue },

        DiagnosticInfo = { fg = matugen_colors.blue },
        DiagnosticWarn = { fg = matugen_colors.yellow },
        DiagnosticError = { fg = matugen_colors.red },
        DiagnosticHint = { fg = matugen_colors.cyan },
        DiagnosticDeprecated = { strikethrough = false },
        LspReferenceRead = { bg = matugen_colors.mOnSecondary },

        DiagnosticVirtualTextInfo = { bg = matugen_colors.mSurface },
        DiagnosticVirtualTextWarn = { fg = colors.warning, bg = matugen_colors.mSurface },
        DiagnosticVirtualTextError = { fg = colors.error, bg = matugen_colors.mSurface },
        DiagnosticVirtualTextHint = { fg = colors.hint, bg = matugen_colors.mSurface },

        GitSignsAdd = { fg = matugen_colors.mPrimary },
        GitSignsChange = { fg = matugen_colors.mOnPrimary },

        WinSeparator = { fg = matugen_colors.mOnSecondary },

        SnacksProfilesBadgeInfo = { bg = matugen_colors.mSurface },
        SignColumn = { bg = matugen_colors.mSurface },
        CoverageCovered = { fg = "#00FF00" },
        CoveragePartial = { fg = "#FFFF00" },
        CoverageUncovered = { fg = "#FF2255" },
        BlanketCovered = { fg = "#00FF00" },
        BlanketPartial = { fg = "#FFFF00" },
        BlanketUncovered = { fg = "#FF2255" },
    }
    return result
end

M.setup = function()
    pcall(reloadTheme)

    return result
end

return M
