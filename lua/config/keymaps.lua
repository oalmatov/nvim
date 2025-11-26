local map = vim.keymap.set

-- clipboard
map('n', '<leader>y', '"+y', { noremap = true, silent = true, desc = 'Yank to clipboard' })
map({ 'v', 'x' }, '<leader>y', '"+y', { noremap = true, silent = true, desc = 'Yank to clipboard' })
map({ 'n', 'v', 'x' }, '<leader>yy', '"+yy', { noremap = true, silent = true, desc = 'Yank line to clipboard' })
map({ 'n', 'v', 'x' }, '<leader>Y', '"+yy', { noremap = true, silent = true, desc = 'Yank line to clipboard' })

-- telescope
local builtin = require('telescope.builtin')
map('n', 'ff', builtin.find_files, { desc = 'Telescope find files' })
map('n', 'fg', builtin.live_grep, { desc = 'Telescope live grep' })
map('n', 'fd', builtin.lsp_document_symbols, { desc = 'Telescope document symbols' })
map('n', 'fb', builtin.buffers, { desc = 'Telescope buffers' })
map('n', 'gr', builtin.lsp_references, { desc = 'Telescope references' })

-- window management
map('n', '<leader>=', ':split<CR><C-w>j', { noremap = true, silent = true })
map('n', '<leader>/', ':vsplit<CR><C-w>l', { noremap = true, silent = true })
map('n', '<leader>h', '<C-w>h', { noremap = true, silent = true })
map('n', '<leader>j', '<C-w>j', { noremap = true, silent = true })
map('n', '<leader>k', '<C-w>k', { noremap = true, silent = true })
map('n', '<leader>l', '<C-w>l', { noremap = true, silent = true })

-- file explorers
map('n', '<leader>e', ':Oil<CR>', { desc = 'Toggle Oil' })
map('n', '<leader>t', ':Neotree toggle<CR>', { desc = 'Toggle neo-tree' })

-- misc
map({ 'n', 'v' }, '<Esc><Esc>', vim.cmd.nohlsearch, { desc = 'Clear search highlight' })

-- lsp
local M = {}

function M.lsp(bufnr)
    local opts = { buffer = bufnr }
    map('n', 'K', vim.lsp.buf.hover, opts)
    map('n', 'gd', vim.lsp.buf.definition, opts)
    map('n', 'gi', vim.lsp.buf.implementation, opts)
    map('n', 'go', vim.lsp.buf.type_definition, opts)
    map('n', 'gs', vim.lsp.buf.signature_help, opts)
    map('n', '<F12>', vim.lsp.buf.rename, opts)
    map('n', '<F10>', function() vim.lsp.buf.format({ async = true }) end, opts)
    map('n', 'g.', vim.lsp.buf.code_action, opts)
end

return M
