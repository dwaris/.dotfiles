return {
    {
        'lewis6991/gitsigns.nvim',
        opts = {
            on_attach = function(bufnr)
                local gitsigns = require 'gitsigns'

                local function map(mode, lhs, rhs, desc)
                    vim.keymap.set(mode, lhs, rhs, {
                        buffer = bufnr,
                        desc = desc,
                    })
                end

                map('n', '<leader>gn', gitsigns.next_hunk, 'Git next hunk')
                map('n', '<leader>gp', gitsigns.prev_hunk, 'Git previous hunk')
                map('n', '<leader>gs', gitsigns.stage_hunk, 'Git stage hunk')
                map('n', '<leader>gr', gitsigns.reset_hunk, 'Git reset hunk')
                map(
                    'n',
                    '<leader>gS',
                    gitsigns.stage_buffer,
                    'Git stage buffer'
                )
                map(
                    'n',
                    '<leader>gu',
                    gitsigns.undo_stage_hunk,
                    'Git undo stage hunk'
                )
                map(
                    'n',
                    '<leader>gP',
                    gitsigns.preview_hunk,
                    'Git preview hunk'
                )
                map('n', '<leader>gb', gitsigns.blame_line, 'Git blame line')
                map('n', '<leader>gq', function()
                    gitsigns.setqflist 'all'
                end, 'Git all hunks to quickfix')
                map(
                    'n',
                    '<leader>tb',
                    gitsigns.toggle_current_line_blame,
                    'Toggle git inline blame'
                )
            end,
        },
    },
    {
        'sindrets/diffview.nvim',
        cmd = { 'DiffviewOpen', 'DiffviewClose', 'DiffviewFileHistory' },
        opts = {},
        keys = {
            {
                '<leader>gd',
                function()
                    if next(require('diffview.lib').views) == nil then
                        vim.cmd 'DiffviewOpen'
                    else
                        vim.cmd 'DiffviewClose'
                    end
                end,
                desc = 'Toggle Diffview',
            },
            {
                '<leader>gh',
                '<cmd>DiffviewFileHistory %<cr>',
                desc = 'Diffview File History',
            },
        },
    },
}
