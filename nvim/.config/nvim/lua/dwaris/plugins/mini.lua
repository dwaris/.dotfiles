return {
    {
        'echasnovski/mini.surround',
        event = 'VeryLazy',
        opts = {
            mappings = {
                add = 'gsa',
                delete = 'gsd',
                find = 'gsf',
                find_left = 'gsF',
                highlight = 'gsh',
                replace = 'gsr',
            },
        },
    },
    {
        'echasnovski/mini.pairs',
        event = 'VeryLazy',
        opts = {},
    },
    {
        'echasnovski/mini.ai',
        event = 'VeryLazy',
        dependencies = { 'nvim-treesitter/nvim-treesitter-textobjects' },
        opts = function()
            local ai = require 'mini.ai'
            return {
                n_lines = 500,
                custom_textobjects = {
                    o = ai.gen_spec.treesitter {
                        a = {
                            '@block.outer',
                            '@conditional.outer',
                            '@loop.outer',
                        },
                        i = {
                            '@block.inner',
                            '@conditional.inner',
                            '@loop.inner',
                        },
                    },
                    f = ai.gen_spec.treesitter {
                        a = '@function.outer',
                        i = '@function.inner',
                    },
                    c = ai.gen_spec.treesitter {
                        a = '@class.outer',
                        i = '@class.inner',
                    },
                    u = ai.gen_spec.function_call(),
                },
            }
        end,
    },
    {
        'echasnovski/mini.splitjoin',
        event = 'VeryLazy',
        opts = {},
    },
}
