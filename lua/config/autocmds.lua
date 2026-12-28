-- c and rust files
vim.api.nvim_create_autocmd({ 'BufNewFile', 'BufRead' }, {
    pattern = { '*.c', '*.rs' },
    command = 'set syntax=c textwidth=79',
})

-- frontend/react files
vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'typescript', 'typescriptreact', 'javascript', 'javascriptreact', 'json', 'css', 'html', 'astro' },
    command = 'setlocal tabstop=2 softtabstop=2 shiftwidth=2',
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
                -- Skip LSP formatting for filetypes whose LSP formatter
                -- diverges from a project's prettier config. Run prettier
                -- (e.g. `pnpm format`) for these instead.
                local skip_lsp_format = { html = true }
                if skip_lsp_format[vim.bo[args.buf].filetype] then
                    return
                end
                vim.lsp.buf.format({ async = false, id = args.data.client_id })
            end,
        })
    end,
})
