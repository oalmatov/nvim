return {
    {
        "ibhagwan/fzf-lua",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        keys = {
            { 'ff', function() require('fzf-lua').files() end,                desc = 'Find files' },
            { 'fg', function() require('fzf-lua').live_grep() end,            desc = 'Live grep' },
            { 'fb', function() require('fzf-lua').buffers() end,              desc = 'Find buffers' },
            { 'fd', function() require('fzf-lua').lsp_document_symbols() end, desc = 'Find document symbols' },
            { 'gr', function() require('fzf-lua').lsp_references() end,       desc = 'Find references' },
            { 'gd', function() require('fzf-lua').lsp_definitions() end,      desc = 'Find definitions' },
            { 'gi', function() require('fzf-lua').lsp_implementations() end,  desc = 'Find implementations' },
            { 'go', function() require('fzf-lua').lsp_typedefs() end,         desc = 'Find type definitions' },
        },
    },
    {
        'windwp/nvim-autopairs',
        event = 'InsertEnter',
        config = true,
    },
    {
        'windwp/nvim-ts-autotag',
        event = 'InsertEnter',
        ft = { 'html', 'javascriptreact', 'typescriptreact', 'astro' },
        config = function()
            require('nvim-ts-autotag').setup({
                opts = {
                    enable_close = true,
                    enable_rename = true,
                    enable_close_on_slash = true,
                },
            })
        end,
    },
    {
        'kylechui/nvim-surround',
        version = '*',
        event = 'VeryLazy',
        config = function()
            require('nvim-surround').setup()
        end,
    },
    {
        'stevearc/oil.nvim',
        opts = {
            skip_confirm_for_simple_edits = true,
            prompt_save_on_select_new_entry = false,
            view_options = {
                show_hidden = true,
            }
        },
        dependencies = { 'nvim-tree/nvim-web-devicons' },
    },
    {
        -- writing blog posts, only on machines that have the blog
        dir = '~/projects/neocities/nvim',
        name = 'webmar',
        main = 'webmar',
        enabled = vim.fn.isdirectory(vim.fs.normalize('~/projects/neocities/nvim')) == 1,
        opts = {},
    },
}
