local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'folke/flash.nvim',
}

local kmap = vim.keymap
local flash = require 'flash'

flash.setup {
  modes = {
    search = { enabled = true }, -- Enable flash on search (/)
    char = { jump_labels = true }, -- Enable flash on f,t,F,T motions
  },
}

kmap.set({ 'c' }, '<c-s>', function() flash.toggle() end, { desc = 'Toggle Flash on search' })
kmap.set({ 'n', 'x', 'o' }, '<leader>jj', function() flash.jump() end, { desc = 'Flash Jump' })
kmap.set({ 'n', 'o', 'x' }, '<leader>jw', function() flash.jump { pattern = vim.fn.expand '<cword>' } end, { desc = 'Flash Jump word under cursor' })
kmap.set({ 'n', 'x', 'o' }, '<leader>jJ', function() flash.treesitter() end, { desc = 'Flash Treesitter' })
-- Durante um operador pendente - após `y`, `d` ou `c`, pressione o atalho e localize um destino;
-- complete a operação com um movimento Vim, ex: `iw` ou `aw`. O operador será aplicado e o cursor voltará à posição original
kmap.set('o', '<leader>jr', function() flash.remote() end, { desc = 'Flash Remote' })
-- Durante um operador pendente - após `y`, `d` ou `c`, pressione o atalho e localize um destino;
-- permite escolher o trecho sintático ao redor da correspondência.
kmap.set({ 'o', 'x' }, '<leader>jR', function() flash.treesitter_search() end, { desc = 'Treesitter Search' })
