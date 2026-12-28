local Terminal = require('toggleterm.terminal').Terminal

local lazygit = Terminal:new({
    cmd = 'lazygit',
    dir = 'git_dir',
    direction = 'float',
    float_opts = {
        border = 'none',
        width = function() return vim.o.columns end,
        height = function() return vim.o.lines end,
        row = 0,
        col = 0,
    },
    on_open = function(term)
        vim.cmd('startinsert!')
        vim.api.nvim_buf_set_keymap(term.bufnr, 'n', 'q', '<cmd>close<CR>', { noremap = true, silent = true })
    end,
    on_close = function()
        vim.cmd('startinsert!')
    end,
})

function _G.LazyGitToggle()
    lazygit:toggle()
end

vim.keymap.set('n', '<leader>g', '<cmd>lua LazyGitToggle()<CR>', { noremap = true, silent = true })
