-- ===========================================================================
-- [[ CUSTOM OPTIONS ]]
-- ===========================================================================

vim.cmd.colorscheme 'retrobox'
vim.o.relativenumber = true
vim.o.wrap = true -- Wrap long lines
vim.o.synmaxcol = 300 -- Default is 3.000
vim.o.shiftwidth = 0 -- Follow tabstop value
vim.o.tabstop = 2 -- Visual width of a tab character
vim.o.softtabstop = 2 -- Spaces inserted/removed in INSERT mode
vim.o.expandtab = true -- Use spaces instead of tab character
vim.o.shiftround = true -- Round indent to multiple of shiftwidth
-- vim.cmd 'filetype indent on' -- Enable language-specific indentation
vim.o.foldenable = true -- Permite colapsar/dobrar codigo
vim.o.foldlevel = 99 -- Open all folds by default
vim.o.foldmethod = 'expr' -- Use expression for folding
vim.o.foldexpr = 'v:lua.vim.treesitter.foldexpr()' -- Use Treesitter for folding. Need TreeSitter installed and configured
vim.opt.spelllang = { 'pt_br', 'en' } -- setlocal spelllang
--vim.o.writebackup = false -- Don't create temporary backup while writing
vim.o.swapfile = false -- Don't create swap files (good with version control)
-- o.completeopt = "menu,menuone,noselect,noinsert,popup,fuzzy"
-- o.pumheight = 10 -- Maximum height for completion menu
-- o.pumblend = 10 -- Completion menu transparency (0-100)
vim.opt.path = { '.', '**' } -- Search files recursively in subdirectories
vim.o.wildmode = 'longest:full,full' -- Command completion behavior
vim.opt.wildignore = { '*.o', '*.obj', '*.pyc', '*.class', '*.jar', '*/.git/*', '*/node_modules/*', '*/__pycache__/*' }
vim.opt.diffopt:append { 'linematch:60', 'algorithm:patience' } -- Better diff algorithms
