local keymaps = require('config.keymaps')

local M = {}

local function on_attach(client, bufnr)
    if type(client) == 'table' and client.buf and not bufnr then
        bufnr = client.buf
    end

    if not bufnr then
        return
    end

    keymaps.lsp(bufnr)

    vim.diagnostic.config({
        float = { source = true },

    })

    vim.o.updatetime = 250
    vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
        buffer = bufnr,
        callback = function()
            vim.diagnostic.open_float(nil, { focus = false })
        end,
    })
end

function M.setup()
    require('mason').setup({})

    local capabilities = require('cmp_nvim_lsp').default_capabilities()

    -- Defaults merged into every server config. mason-lspconfig v2 removed the
    -- `handlers` option, so per-server config now goes through vim.lsp.config
    -- (Neovim 0.11+) and installed servers are auto-enabled by setup() below.
    vim.lsp.config('*', {
        capabilities = capabilities,
        on_attach = on_attach,
    })

    vim.lsp.config('basedpyright', {
        settings = {
            basedpyright = {
                analysis = {
                    typeCheckingMode = 'basic',
                },
            },
        },
    })

    -- ruff is diagnostics/format only; keymaps + hover come from basedpyright
    vim.lsp.config('ruff', {
        on_attach = function() end,
    })

    vim.lsp.config('html', {
        settings = {
            html = {
                format = {
                    indentInnerHtml = true,
                },
            },
        },
    })

    vim.lsp.config('vtsls', {
        root_markers = { 'tsconfig.json', 'package.json' },
    })

    require('mason-lspconfig').setup({})
end

return M
