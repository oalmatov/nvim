return {
    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        config = function()
            require('lualine').setup({
                options = {
                    section_separators = '',
                    component_separators = '',
                },
                sections = {
                    lualine_x = { 'filetype' },
                },
            })
        end,
    },
    {
        'nvim-treesitter/nvim-treesitter',
        main = 'nvim-treesitter.configs',
        build = ':TSUpdate',
        opts = {
            ensure_installed = { 'bash', 'c', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc' },
            auto_install = true,
            highlight = { enable = true },
            -- markdown: breaks the hanging indent when `gw` rewraps list items
            indent = { enable = true, disable = { 'markdown' } },
        },
    },
}
