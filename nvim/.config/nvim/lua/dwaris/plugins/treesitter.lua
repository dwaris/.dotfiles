return {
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

        -- Automatically start Treesitter highlighting on supported buffers
        vim.api.nvim_create_autocmd('FileType', {
            callback = function()
                pcall(vim.treesitter.start)
            end,
        })
    end,
}
