return {
    {
        "ellisonleao/gruvbox.nvim",
        laz = false,
        priority = 1000,
        config = function()
            require("gruvbox").setup({
                contrast = "hard"
            })
            vim.cmd([[colorscheme gruvbox]])
        end,
    },

    {
        'windwp/nvim-autopairs',
        event = "InsertEnter",
        config = true
    },

    {
        "windwp/nvim-ts-autotag",
        event = "InsertEnter",
        ft = { "html", "javascriptreact", "typescriptreact", "astro" },
        config = function()
            require("nvim-ts-autotag").setup({
                opts = {
                    enable_close = true,
                    enable_rename = true,
                    enable_close_on_slash = true,
                },
            })
        end,
    },

    {
        'nvim-treesitter/nvim-treesitter',
        main = 'nvim-treesitter.configs',
        opts = {
            ensure_installed = { 'bash', 'c', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc' },
            auto_install = true,
            highlight = {
                enable = true,
            },
            indent = { enable = true },
        },
    },

    {
        "kylechui/nvim-surround",
        version = "*",
        event = "VeryLazy",
        opts = function()
            require("nvim-surround").setup()
        end
    },

    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = function()
            require("lualine").setup({
                options = {
                    section_separators = '',
                    component_separators = '',
                },
                sections = {
                    lualine_x = { 'filetype' },
                }
            })
        end
    },

    {
        "tpope/vim-fugitive",
    },
    {
        'mason-org/mason.nvim',
        version = "^1.0.0"
    },
    {
        'mason-org/mason-lspconfig.nvim',
        version = "^1.0.0"
    },
    {
        "neovim/nvim-lspconfig",
    },
    {
        'hrsh7th/cmp-nvim-lsp',
    },
    {
        'hrsh7th/nvim-cmp',
        event = { "InsertEnter", "CmdlineEnter" },
        dependencies = {
            'hrsh7th/cmp-nvim-lsp',
            'hrsh7th/cmp-buffer',
            'hrsh7th/cmp-path',
            'L3MON4D3/LuaSnip',
            'saadparwaiz1/cmp_luasnip',
            'hrsh7th/cmp-cmdline',
        },
        config = function()
            local cmp = require('cmp')
            local luasnip = require('luasnip')
            local kind_icons = {
                Text = "",
                Method = "",
                Function = "",
                Constructor = "",
                Field = "",
                Variable = "",
                Class = "",
                Interface = "",
                Module = "",
                Property = "",
                Unit = "",
                Value = "",
                Enum = "",
                Keyword = "",
                Snippet = "",
                Color = "",
                File = "",
                Reference = "",
                Folder = "",
                EnumMember = "",
                Constant = "",
                Struct = "",
                Event = "",
                Operator = "",
                TypeParameter = "",
            }

            cmp.setup({
                sources = {
                    { name = 'nvim_lsp' },
                    { name = 'luasnip' },
                    { name = 'buffer' },
                    { name = 'path' },
                },
                mapping = cmp.mapping.preset.insert({
                    -- `Enter` key to confirm completion
                    ['<CR>'] = cmp.mapping.confirm({ select = false }),

                    -- Ctrl+Space to trigger completion menu
                    ['<C-<Space>'] = cmp.mapping.complete(),

                    -- Scroll up and down in the completion documentation
                    ['<C-u'] = cmp.mapping.scroll_docs(-4),
                    ['<C-d>'] = cmp.mapping.scroll_docs(4),

                    ['<Tab>'] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_next_item()
                        elseif luasnip.expand_or_jumpable() then
                            luasnip.expand_or_jump()
                        else
                            fallback()
                        end
                    end, { 'i', 's' }),

                    ['<S-Tab>'] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_prev_item()
                        elseif luasnip.jumpable(-1) then
                            luasnip.jump(-1)
                        else
                            fallback()
                        end
                    end, { 'i', 's' }),
                }),
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },
                formatting = {
                    fields = { "kind", "abbr", "menu" },
                    format = function(entry, vim_item)
                        vim_item.kind = string.format("%s", kind_icons[vim_item.kind])
                        vim_item.menu = ({
                            nvim_lsp = "[LSP]",
                            luasnip = "[Snippet]",
                            buffer = "[Buffer]",
                            path = "[Path]",
                        })[entry.source.name]
                        return vim_item
                    end,
                },
            })

            cmp.setup.cmdline('/', {
                mapping = cmp.mapping.preset.cmdline(),
                sources = {
                    { name = 'buffer' }
                }
            })

            cmp.setup.cmdline(':', {
                mapping = cmp.mapping.preset.cmdline(),
                sources = cmp.config.sources({
                    { name = 'path' }
                }, {
                    { name = 'cmdline' }
                })
            })
        end
    },
    { 'hrsh7th/cmp-buffer' },
    { 'hrsh7th/cmp-path' },
    { 'L3MON4D3/LuaSnip' },
    { 'saadparwaiz1/cmp_luasnip' },

    {
        'nvim-telescope/telescope.nvim',
        tag = '0.1.8',
        dependencies = { 'nvim-lua/plenary.nvim' },
        opts = function()
            local actions = require('telescope.actions')
            require('telescope').setup({
                defaults = {
                    mappings = {
                        i = {
                            ["<esc>"] = actions.close,
                        },
                    },
                }
            })
        end
    },

    {
        "epwalsh/obsidian.nvim",
        version = "*",
        lazy = true,
        event = {
            "BufReadPre /Users/oalmatov/Library/Mobile Documents/iCloud~md~obsidian/Documents/plan/*.md",
        },
        dependencies = {
            "nvim-lua/plenary.nvim",
        },
        opts = {
            workspaces = {
                {
                    name = "plan",
                    path =
                    "/Users/oalmatov/Library/Mobile Documents/iCloud~md~obsidian/Documents/plan",
                },
            },
            ui = {
                enable = false,
            }
        },
    },

    {
        'stevearc/oil.nvim',
        opts = {
            skip_confirm_for_simple_edits = true,
            prompt_save_on_select_new_entry = false,
        },
        -- Optional dependencies
        dependencies = { "nvim-tree/nvim-web-devicons" },
    },

    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        opts = {
            indent = { char = "│" },
        },
    },

    -- Sticky context (shows what block you're in)
    {
        "nvim-treesitter/nvim-treesitter-context",
        opts = {
            enable = true,
            max_lines = 1,
        },
    },

    -- Rainbow parentheses / delimiters
    {
        "HiPhish/rainbow-delimiters.nvim",
        config = function()
            local rainbow_delimiters = require("rainbow-delimiters")
            vim.g.rainbow_delimiters = {
                strategy = {
                    [""] = rainbow_delimiters.strategy["global"],
                    vim = rainbow_delimiters.strategy["local"],
                },
                query = {
                    [""] = "rainbow-delimiters",
                    lua = "rainbow-blocks",
                },
                highlight = {
                    "RainbowDelimiterRed",
                    "RainbowDelimiterYellow",
                    "RainbowDelimiterBlue",
                    "RainbowDelimiterOrange",
                    "RainbowDelimiterGreen",
                    "RainbowDelimiterViolet",
                    "RainbowDelimiterCyan",
                },
            }
        end,
    },
    {
        'akinsho/toggleterm.nvim',
        version = "*",
        config = true,
    },
    {
        'NickvanDyke/opencode.nvim',
        dependencies = {
            -- Recommended for better prompt input, and required to use `opencode.nvim`'s embedded terminal — otherwise optional
            { 'folke/snacks.nvim', opts = { input = { enabled = true } } },
        },
        config = function()
            vim.g.opencode_opts = {
                -- Your configuration, if any — see `lua/opencode/config.lua`
            }

            -- Required for `opts.auto_reload`
            vim.opt.autoread = true

            -- Recommended keymaps
            vim.keymap.set('n', '<leader>ot', function() require('opencode').toggle() end,
                { desc = 'Toggle opencode' })
            vim.keymap.set('n', '<leader>oA', function() require('opencode').ask() end,
                { desc = 'Ask opencode' })
            vim.keymap.set('n', '<leader>oa', function() require('opencode').ask('@cursor: ') end,
                { desc = 'Ask opencode about this' })
            vim.keymap.set('v', '<leader>oa', function() require('opencode').ask('@selection: ') end,
                { desc = 'Ask opencode about selection' })
            vim.keymap.set('n', '<leader>on', function() require('opencode').command('session_new') end,
                { desc = 'New opencode session' })
            vim.keymap.set('n', '<leader>oy', function() require('opencode').command('messages_copy') end,
                { desc = 'Copy last opencode response' })
            vim.keymap.set('n', '<S-C-u>',
                function() require('opencode').command('messages_half_page_up') end,
                { desc = 'Messages half page up' })
            vim.keymap.set('n', '<S-C-d>',
                function() require('opencode').command('messages_half_page_down') end,
                { desc = 'Messages half page down' })
            vim.keymap.set({ 'n', 'v' }, '<leader>os', function() require('opencode').select() end,
                { desc = 'Select opencode prompt' })

            -- Example: keymap for custom prompt
            vim.keymap.set('n', '<leader>oe',
                function() require('opencode').prompt('Explain @cursor and its context') end,
                { desc = 'Explain this code' })
        end,
    },

    {
        "supermaven-inc/supermaven-nvim",
        config = function()
            require("supermaven-nvim").setup({
                keymaps = {
                    accept_suggestion = "<Right>",
                    clear_suggestion = "<C-]>",
                    accept_word = "<C-j>",
                },
            })
        end,
    },

    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "MunifTanjim/nui.nvim",
        },
        opts = {
            filesystem = {
                filtered_items = {
                    visible = true,
                },
                follow_current_file = {
                    enabled = true,
                },
                window = {
                    position = "right",
                },
            },
        },
        keys = {
            { "<leader>t", "<Cmd>Neotree toggle<CR>", desc = "Toggle neo-tree" },
        },
    },
}
