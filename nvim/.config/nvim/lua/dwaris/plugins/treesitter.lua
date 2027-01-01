return {
    {
        'nvim-treesitter/nvim-treesitter',
        lazy = false,
        build = ':TSUpdate',
        config = function()
            local ts = require 'nvim-treesitter'

            ts.setup {
                install_dir = vim.fn.stdpath 'data' .. '/site',
            }

            ts.install {
                'bash',
                'c',
                'c_sharp',
                'cpp',
                'css',
                'diff',
                'elixir',
                'go',
                'haskell',
                'heex',
                'html',
                'javascript',
                'json',
                'latex',
                'lua',
                'luadoc',
                'markdown',
                'markdown_inline',
                'matlab',
                'nix',
                'python',
                'query',
                'regex',
                'rust',
                'toml',
                'tsx',
                'typescript',
                'vim',
                'vimdoc',
                'vue',
                'yaml',
            }

            -- Automatically start Treesitter highlighting and indentation on supported buffers
            vim.api.nvim_create_autocmd('FileType', {
                callback = function()
                    if pcall(vim.treesitter.start) then
                        vim.bo.indentexpr =
                            "v:lua.require'nvim-treesitter'.indentexpr()"
                    end
                end,
            })
        end,
    },
    {
        'nvim-treesitter/nvim-treesitter-textobjects',
        branch = 'main',
        event = 'VeryLazy',
        dependencies = { 'nvim-treesitter/nvim-treesitter' },
        config = function()
            require('nvim-treesitter-textobjects').setup {
                move = {
                    set_jumps = true,
                },
            }

            local move = require 'nvim-treesitter-textobjects.move'
            local modes = { 'n', 'x', 'o' }
            local motions = {
                [']f'] = {
                    fn = move.goto_next_start,
                    query = '@function.outer',
                    desc = 'Next function start',
                },
                ['[f'] = {
                    fn = move.goto_previous_start,
                    query = '@function.outer',
                    desc = 'Previous function start',
                },
                [']F'] = {
                    fn = move.goto_next_end,
                    query = '@function.outer',
                    desc = 'Next function end',
                },
                ['[F'] = {
                    fn = move.goto_previous_end,
                    query = '@function.outer',
                    desc = 'Previous function end',
                },
                [']c'] = {
                    fn = move.goto_next_start,
                    query = '@class.outer',
                    desc = 'Next class start',
                },
                ['[c'] = {
                    fn = move.goto_previous_start,
                    query = '@class.outer',
                    desc = 'Previous class start',
                },
                [']C'] = {
                    fn = move.goto_next_end,
                    query = '@class.outer',
                    desc = 'Next class end',
                },
                ['[C'] = {
                    fn = move.goto_previous_end,
                    query = '@class.outer',
                    desc = 'Previous class end',
                },
                [']a'] = {
                    fn = move.goto_next_start,
                    query = '@parameter.inner',
                    desc = 'Next parameter start',
                },
                ['[a'] = {
                    fn = move.goto_previous_start,
                    query = '@parameter.inner',
                    desc = 'Previous parameter start',
                },
                [']A'] = {
                    fn = move.goto_next_end,
                    query = '@parameter.inner',
                    desc = 'Next parameter end',
                },
                ['[A'] = {
                    fn = move.goto_previous_end,
                    query = '@parameter.inner',
                    desc = 'Previous parameter end',
                },
            }

            for lhs, spec in pairs(motions) do
                vim.keymap.set(modes, lhs, function()
                    spec.fn(spec.query, 'textobjects')
                end, { desc = spec.desc })
            end
        end,
    },
}
