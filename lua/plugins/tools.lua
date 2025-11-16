return {
    {
        'nvim-telescope/telescope.nvim',
        tag = '0.1.8',
        dependencies = { 'nvim-lua/plenary.nvim' },
        config = function()
            local actions = require('telescope.actions')
            require('telescope').setup({
                defaults = {
                    mappings = {
                        i = {
                            ['<esc>'] = actions.close,
                        },
                    },
                },
            })
        end,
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
        'nvim-neo-tree/neo-tree.nvim',
        branch = 'v3.x',
        dependencies = {
            'nvim-lua/plenary.nvim',
            'nvim-tree/nvim-web-devicons',
            'MunifTanjim/nui.nvim',
        },
        opts = {
            filesystem = {
                filtered_items = { visible = true },
                follow_current_file = { enabled = true },
                window = { position = 'right' },
            },
        },
    },
    {
        'epwalsh/obsidian.nvim',
        version = '*',
        lazy = true,
        event = {
            'BufReadPre /Users/oalmatov/Library/Mobile Documents/iCloud~md~obsidian/Documents/plan/*.md',
        },
        dependencies = { 'nvim-lua/plenary.nvim' },
        opts = {
            workspaces = {
                {
                    name = 'plan',
                    path = '/Users/oalmatov/Library/Mobile Documents/iCloud~md~obsidian/Documents/plan',
                },
            },
            ui = { enable = false },
        },
    },
    {
        'supermaven-inc/supermaven-nvim',
        config = function()
            require('supermaven-nvim').setup({
                keymaps = {
                    accept_suggestion = '<Right>',
                    clear_suggestion = '<C-]>',
                    accept_word = '<C-j>',
                },
            })
        end,
    },
}
