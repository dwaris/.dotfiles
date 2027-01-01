return {
    {
        'folke/flash.nvim',
        event = 'VeryLazy',
        opts = {},
        keys = {
            {
                's',
                mode = { 'n', 'x', 'o' },
                function()
                    require('flash').jump()
                end,
                desc = 'Flash',
            },
            {
                'S',
                mode = { 'n', 'x', 'o' },
                function()
                    require('flash').treesitter()
                end,
                desc = 'Flash Treesitter',
            },
            {
                'r',
                mode = 'o',
                function()
                    require('flash').remote()
                end,
                desc = 'Remote Flash',
            },
            {
                'R',
                mode = { 'o', 'x' },
                function()
                    require('flash').treesitter_search()
                end,
                desc = 'Treesitter Search',
            },
            {
                '<C-s>',
                mode = 'c',
                function()
                    require('flash').toggle()
                end,
                desc = 'Toggle Flash Search',
            },
        },
    },
    {
        'folke/ts-comments.nvim',
        event = 'VeryLazy',
        opts = {},
    },
    {
        'folke/todo-comments.nvim',
        event = 'VeryLazy',
        dependencies = { 'nvim-lua/plenary.nvim' },
        opts = {},
        keys = {
            {
                ']t',
                function()
                    require('todo-comments').jump_next()
                end,
                desc = 'Next Todo Comment',
            },
            {
                '[t',
                function()
                    require('todo-comments').jump_prev()
                end,
                desc = 'Previous Todo Comment',
            },
            {
                '<leader>st',
                function()
                    Snacks.picker.todo_comments()
                end,
                desc = 'Search Todos',
            },
            {
                '<leader>sT',
                function()
                    Snacks.picker.todo_comments {
                        keywords = { 'TODO', 'FIX', 'FIXME' },
                    }
                end,
                desc = 'Search Todo/Fix/Fixme',
            },
        },
    },
    {
        'cbochs/grapple.nvim',
        event = { 'BufReadPost', 'BufNewFile' },
        cmd = 'Grapple',
        opts = {
            scope = 'git_branch',
        },
        keys = {
            { '<leader>m', '<cmd>Grapple toggle<cr>', desc = 'Grapple toggle' },
            {
                '<leader>M',
                '<cmd>Grapple toggle_tags<cr>',
                desc = 'Grapple menu',
            },
            {
                '<leader>1',
                '<cmd>Grapple select index=1<cr>',
                desc = 'Grapple select 1',
            },
            {
                '<leader>2',
                '<cmd>Grapple select index=2<cr>',
                desc = 'Grapple select 2',
            },
            {
                '<leader>3',
                '<cmd>Grapple select index=3<cr>',
                desc = 'Grapple select 3',
            },
            {
                '<leader>4',
                '<cmd>Grapple select index=4<cr>',
                desc = 'Grapple select 4',
            },
            {
                '<leader>5',
                '<cmd>Grapple select index=5<cr>',
                desc = 'Grapple select 5',
            },
        },
    },
}
