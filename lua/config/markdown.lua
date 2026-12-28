local M = {}

-- Stands in for the cursor while a paragraph is rewrapped.
local CURSOR = '\1'

-- Lines that must not be joined: hard breaks (trailing double space or
-- backslash), standalone images and half-typed tables.
local function has_intentional_breaks(lines)
    for index, line in ipairs(lines) do
        local is_hard_break = index < #lines and (line:match('  $') or line:match('\\$'))

        if is_hard_break or line:match('^%s*!%[.*%)%s*$') or line:match('^%s*|') then
            return true
        end
    end

    return false
end

-- Words that would start a list, heading, quote, etc. at the start of a line.
local function is_block_marker(word)
    return word:match('^[-+*=#]+$') or word:match('^%d+[.)]$') or word:match('^[>|<]')
        or word:match('^```') or word:match('^~~~')
end

-- A fresh line from <CR>, or one that may be turning into a list item, fence,
-- image, etc. Joining it to the line above would fight the typing.
local function is_starting_block(text_before_cursor)
    local text = text_before_cursor:gsub('^[%s>]*', '')

    return text:match('^[-+*=#`~|]*%s*$') or text:match('^%d+[.)]?%s*$') or text:match('^!')
end

-- Until its closing `---` is typed, frontmatter parses as an ordinary paragraph.
local function has_unclosed_frontmatter(buffer)
    if vim.api.nvim_buf_get_lines(buffer, 0, 1, false)[1] ~= '---' then
        return false
    end

    return not vim.list_contains(vim.api.nvim_buf_get_lines(buffer, 1, -1, false), '---')
end

-- 0-based { start_row, start_column, end_row } of paragraphs touching the rows.
local function find_paragraphs(buffer, first_row, last_row)
    local parser = vim.treesitter.get_parser(buffer, 'markdown', { error = false })

    if not parser then
        return {}
    end

    local query = vim.treesitter.query.parse('markdown', '(paragraph) @paragraph')
    local root = parser:parse()[1]:root()
    local ranges = {}

    for _, node in query:iter_captures(root, buffer, first_row, last_row + 1) do
        local start_row, start_column, end_row, end_column = node:range()

        local last_line = vim.api.nvim_buf_get_lines(buffer, end_row, end_row + 1, false)[1] or ''

        -- The node can run into the indent or `>` of the line after it.
        if last_line:sub(1, end_column):match('^[%s>]*$') then
            end_row = end_row - 1
        end

        if start_row <= last_row and end_row >= first_row then
            table.insert(ranges, { start_row, start_column, end_row })
        end
    end

    return ranges
end

-- Greedy wrap. Spacing inside a line is kept; line breaks become one space.
local function wrap(text, first_prefix, next_prefix, width)
    local lines = {}
    local line = first_prefix
    local separator = ''

    for word, next_separator in text:gmatch('(%S+)(%s*)') do
        local candidate = line .. separator .. word
        local visible = candidate:gsub(CURSOR, '')
        local can_break = separator ~= '' and word ~= CURSOR and not is_block_marker((word:gsub(CURSOR, '')))

        if can_break and vim.api.nvim_strwidth(visible) > width then
            table.insert(lines, line)
            candidate = next_prefix .. word
        end

        line = candidate
        separator = next_separator
    end

    table.insert(lines, line .. separator)

    return lines
end

local function reflow_paragraph(buffer, range, cursor)
    local start_row, start_column, end_row = unpack(range)
    local before = vim.api.nvim_buf_get_lines(buffer, start_row, end_row + 1, false)

    if has_intentional_breaks(before) then
        return
    end

    local first_prefix = before[1]:sub(1, start_column)
    local next_prefix = first_prefix:gsub('%[[ xX]%]%s', ''):gsub('[^>%s]', ' ')
    local cursor_index = cursor[1] - start_row
    local pieces = {}

    for index, line in ipairs(before) do
        local prefix = index == 1 and first_prefix or line:match('^[%s>]*')

        if index == cursor_index then
            local column = math.max(cursor[2], #prefix)
            line = line:sub(1, column) .. CURSOR .. line:sub(column + 1)
        end

        local content = line:sub(#prefix + 1)
        table.insert(pieces, index < #before and content:gsub('%s+$', '') or content)
    end

    local after = wrap(table.concat(pieces, ' '), first_prefix, next_prefix, vim.bo[buffer].textwidth)
    local new_cursor

    for index, line in ipairs(after) do
        local position = line:find(CURSOR, 1, true)

        if position then
            new_cursor = { start_row + index, position - 1 }
            after[index] = line:gsub(CURSOR, '')
        end
    end

    if vim.deep_equal(before, after) then
        return
    end

    vim.api.nvim_buf_set_lines(buffer, start_row, end_row + 1, false, after)

    if new_cursor then
        vim.api.nvim_win_set_cursor(0, new_cursor)
    end
end

-- Rewrap the paragraphs touched by the last change, leaving frontmatter, code,
-- tables and headings alone.
function M.reflow_last_change(buffer)
    -- Nothing typed since the last check, e.g. `i<Esc>`.
    if vim.b[buffer].markdown_reflow_tick == vim.b[buffer].changedtick then
        return
    end

    vim.b[buffer].markdown_reflow_tick = vim.b[buffer].changedtick

    -- Not after a reload from disk, or mid-macro.
    if not vim.bo[buffer].modified or vim.fn.reg_executing() ~= '' then
        return
    end

    if vim.bo[buffer].textwidth == 0 or has_unclosed_frontmatter(buffer) then
        return
    end

    local cursor = vim.api.nvim_win_get_cursor(0)
    local first_row = cursor[1] - 1
    local last_row = first_row

    if vim.api.nvim_get_mode().mode:sub(1, 1) == 'i' then
        if is_starting_block(vim.api.nvim_get_current_line():sub(1, cursor[2])) then
            return
        end
    else
        local undo = vim.fn.undotree(buffer)

        -- After an undo, rewrapping would redo what was just undone.
        if undo.seq_cur ~= undo.seq_last then
            return
        end

        first_row = math.min(cursor[1], vim.fn.line("'[")) - 1
        last_row = math.max(cursor[1], vim.fn.line("']")) - 1
        -- One `u` undoes the edit together with its rewrap.
        vim.cmd.undojoin()
    end

    local ranges = find_paragraphs(buffer, math.max(first_row, 0), last_row)

    -- Bottom-up, so earlier ranges stay valid as line counts change.
    for index = #ranges, 1, -1 do
        reflow_paragraph(buffer, ranges[index], cursor)
    end

    vim.b[buffer].markdown_reflow_tick = vim.b[buffer].changedtick
end

return M
