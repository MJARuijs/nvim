-- Options are automatically loaded before lazy.nvim startupopt
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
local opt = vim.opt

opt.expandtab = true -- Use spaces instead of tabs
opt.shiftwidth = 4
opt.tabstop = 4
opt.wrap = false
opt.smartindent = true
-- search settings
opt.ignorecase = true -- ignore case when searching
opt.smartcase = true -- if you include mixed case in your search, assumes you want case-sensitive

opt.clipboard:append("unnamedplus") -- use system clipboard as default register
opt.foldmethod = "indent"
opt.foldopen = ""
-- split windows
opt.splitright = true -- split vertical window to the right
opt.splitbelow = true -- split horizontal window to the bottom

-- turn off swapfile
opt.swapfile = false

opt.number = true
opt.relativenumber = true
opt.cursorline = true

opt.fillchars = {
    foldopen = "",
    foldclose = "",
    fold = " ",
    foldsep = " ",
    diff = "╱",
    eob = " ",
}
opt.foldlevel = 99
opt.foldmethod = "indent"
opt.foldtext = ""

opt.list = true -- Show some invisible charactors (tabs, spaces, etc)

opt.pumblend = 0

-- opt.statuscolumn = ""
opt.signcolumn = "auto:2"

opt.undofile = true
opt.undolevels = 10000
opt.termguicolors = true
opt.wildmode = "longest:full,full"

if vim.g.neovide then
    vim.g.neovide_cursor_animation_length = 0.0
    vim.g.neovide_cursor_short_animation_length = 0.0
    vim.g.neovide_scale_factor = 0.80
    vim.g.neovide_scale_factor = 0.80
    vim.g.neovide_scroll_animation_length = 0.1
    vim.g.neovide_padding_top = 5
    vim.g.neovide_padding_bottom = 0
    vim.g.neovide_padding_left = 5
    vim.g.neovide_padding_right = 5
end
