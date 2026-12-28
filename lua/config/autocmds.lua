-- c and rust files
vim.api.nvim_create_autocmd({ 'BufNewFile', 'BufRead' }, {
    pattern = { '*.c', '*.rs' },
    command = 'set syntax=c textwidth=79 colorcolumn=80',
})

-- frontend/react files
vim.api.nvim_create_autocmd({ 'BufNewFile', 'BufRead' }, {
    pattern = { '*.ts', '*.tsx', '*.js', '*.jsx', '*.json', '*.css', '*.html', '*.astro' },
    command = 'set tabstop=2 softtabstop=2 shiftwidth=2',
})

-- markdown: keep paragraphs wrapped at 79 as they are edited. `comments` drops
-- the default bullet entries so 'formatlistpat' handles them, which indents
-- wrapped list items. `:setlocal textwidth=0` turns wrapping off for a buffer.
vim.api.nvim_create_autocmd('FileType', {
    pattern = 'markdown',
    command = 'setlocal wrap textwidth=79 comments=n:>',
})

vim.api.nvim_create_autocmd({ 'TextChanged', 'TextChangedI', 'InsertLeave' }, {
    group = vim.api.nvim_create_augroup('markdown-reflow', { clear = true }),
    pattern = '*.md',
    callback = function(args)
        -- Obsidian renders single newlines as line breaks by default
        if vim.fs.root(args.buf, '.obsidian') then
            return
        end

        require('config.markdown').reflow_last_change(args.buf)
    end,
})

-- format on save
vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('lsp-format', { clear = true }),
    callback = function(args)
        vim.api.nvim_create_autocmd('BufWritePre', {
            buffer = args.buf,
            callback = function()
                vim.lsp.buf.format({ async = false, id = args.data.client_id })
            end,
        })
    end,
})
