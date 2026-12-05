-- ===========================================================================
-- [[ AUTOCOMMANDS ]] See `:help lua-guide-autocommands`
-- ===========================================================================

local augroup = vim.api.nvim_create_augroup('UserConfig', {})

-- Return the last edit position when opening files
vim.api.nvim_create_autocmd('BufReadPost', {
  group = augroup,
  desc = 'Return to last edit position',
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then pcall(vim.api.nvim_win_set_cursor, 0, mark) end
  end,
})

-- Auto close terminal when process exits
vim.api.nvim_create_autocmd('TermClose', {
  group = augroup,
  desc = 'Auto close terminal on successful exit',
  callback = function()
    if vim.v.event.status == 0 then vim.api.nvim_buf_delete(0, {}) end
  end,
})

-- Disable line numbers in terminal
vim.api.nvim_create_autocmd('TermOpen', {
  group = augroup,
  desc = 'Configure terminal buffer settings',
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.signcolumn = 'no'
    vim.opt_local.foldcolumn = '0'
  end,
})

-- Create directories when saving files
vim.api.nvim_create_autocmd('BufWritePre', {
  group = augroup,
  desc = 'Create parent directories when saving',
  callback = function(event)
    if event.match:match '^%w%w+:[\\/][\\/]' then return end
    local file = vim.uv.fs_realpath(event.match) or event.match
    local dir = vim.fn.fnamemodify(file, ':p:h')
    if vim.fn.isdirectory(dir) == 0 then
      vim.fn.mkdir(dir, 'p')
      vim.notify('Created directory: ' .. dir, vim.log.levels.INFO)
    end
  end,
})

-- Spellchek in Markdown, text and no filetypes
vim.api.nvim_create_autocmd('FileType', {
  group = augroup,
  pattern = { 'markdown', 'text', '' },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.spell = true
  end,
})
