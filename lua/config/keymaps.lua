local map = vim.keymap.set

-- window management
map('n', '<leader>=', ':split<CR><C-w>j', { noremap = true, silent = true })
map('n', '<leader>/', ':vsplit<CR><C-w>l', { noremap = true, silent = true })
map('n', '<leader>h', '<C-w>h', { noremap = true, silent = true })
map('n', '<leader>j', '<C-w>j', { noremap = true, silent = true })
map('n', '<leader>k', '<C-w>k', { noremap = true, silent = true })
map('n', '<leader>l', '<C-w>l', { noremap = true, silent = true })

map('n', '<leader>e', ':Oil<CR>', { desc = 'Toggle Oil' })

-- git
map('n', '<leader>b', ':Git blame<CR>', { desc = 'Git blame' })

-- misc
map({ 'n' }, '<Esc><Esc>', vim.cmd.nohlsearch, { desc = 'Clear search highlight' })

-- lsp
local M = {}

function M.lsp(bufnr)
    local opts = { buffer = bufnr }
    map('n', 'K', vim.lsp.buf.hover, opts)
    map('n', 'gl', function() vim.lsp.buf.format({ async = true }) end, opts)
    map('n', 'g.', vim.lsp.buf.code_action, opts)
    map('n', '<F12>', vim.lsp.buf.rename, opts)
end

return M
