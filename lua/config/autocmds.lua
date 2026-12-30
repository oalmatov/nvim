-- c and rust files
vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'c', 'rust' },
    command = 'setlocal textwidth=79',
})

-- frontend/react files
vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'typescript', 'typescriptreact', 'javascript', 'javascriptreact', 'json', 'css', 'html', 'astro' },
    command = 'setlocal tabstop=2 softtabstop=2 shiftwidth=2',
})

-- format on save
vim.api.nvim_create_autocmd('BufWritePre', {
    group = vim.api.nvim_create_augroup('lsp-format', { clear = true }),
    callback = function(args)
        -- Skip LSP formatting for filetypes whose LSP formatter
        -- diverges from a project's prettier config. Run prettier
        -- (e.g. `pnpm format`) for these instead.
        local skip_lsp_format = { html = true }

        if skip_lsp_format[vim.bo[args.buf].filetype] then
            return
        end

        if #vim.lsp.get_clients({ bufnr = args.buf, method = 'textDocument/formatting' }) > 0 then
            vim.lsp.buf.format({ async = false, bufnr = args.buf })
        end
    end,
})
