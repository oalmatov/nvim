-- Set syntax and textwidth for specific file types
vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
    pattern = { "*.svi", "*.svi.mako", "*.v.mako", "*.sv.mako" },
    command = "set syntax=systemverilog textwidth=0",
})

-- Set syntax, autoindent, and tab settings for C files
vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
    pattern = { "*.c", "*.rs" },
    command = "set syntax=c textwidth=79 colorcolumn=80",
})

-- Set syntax, autoindent, and tab settings for C files
vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
    pattern = { "*.ts", "*.tsx", "*.js", "*.jsx", "*.json", "*.css", "*.html", "*.astro" },
    command = "set tabstop=2 softtabstop=2 shiftwidth=2",
})

vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
    pattern = { "*.md" },
    command = "set wrap textwidth=79 colorcolumn=80 conceallevel=2",
})

vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("lsp", { clear = true }),
    callback = function(args)
        vim.api.nvim_create_autocmd("BufWritePre", {
            buffer = args.buf,
            callback = function()
                vim.lsp.buf.format { async = false, id = args.data.client_id }
            end,
        })
    end
})
