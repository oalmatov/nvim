-- Opens lazygit full screen, in the repo of the current file. Quitting it goes back to where you were.
local function open_lazygit()
    local root = vim.fs.root(0, '.git') or vim.fn.getcwd()
    local buffer = vim.api.nvim_create_buf(false, true)
    vim.bo[buffer].bufhidden = 'wipe'

    local window = vim.api.nvim_open_win(buffer, true, {
        relative = 'editor',
        style = 'minimal',
        border = 'none',
        row = 0,
        col = 0,
        width = vim.o.columns,
        height = vim.o.lines,
    })

    vim.fn.jobstart({ 'lazygit' }, {
        term = true,
        cwd = root,
        on_exit = function()
            if vim.api.nvim_win_is_valid(window) then
                vim.api.nvim_win_close(window, true)
            end

            -- Pick up files that lazygit changed.
            vim.cmd.checktime()
        end,
    })
    vim.cmd.startinsert()
end

vim.keymap.set('n', '<leader>g', open_lazygit, { desc = 'Lazygit' })
