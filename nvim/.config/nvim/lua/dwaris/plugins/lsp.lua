return {
    {
        'folke/lazydev.nvim',
        ft = 'lua',
        opts = {
            library = {
                { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
            },
        },
    },
    {
        'neovim/nvim-lspconfig',
        dependencies = { 'saghen/blink.cmp' },
        config = function()
            local lsp_attach_group =
                vim.api.nvim_create_augroup('lsp-attach', { clear = true })

            local function map(event, keys, func, desc, mode)
                mode = mode or 'n'
                vim.keymap.set(mode, keys, func, {
                    buffer = event.buf,
                    desc = 'LSP: ' .. desc,
                })
            end

            vim.api.nvim_create_autocmd('LspAttach', {
                group = lsp_attach_group,
                callback = function(event)
                    map(event, 'grn', vim.lsp.buf.rename, '[R]e[n]ame')
                    map(
                        event,
                        'gra',
                        vim.lsp.buf.code_action,
                        '[G]oto Code [A]ction',
                        { 'n', 'x' }
                    )
                    map(event, 'grr', function()
                        Snacks.picker.lsp_references()
                    end, '[G]oto [R]eferences')
                    map(event, 'gri', function()
                        Snacks.picker.lsp_implementations()
                    end, '[G]oto [I]mplementation')
                    map(event, 'grd', function()
                        Snacks.picker.lsp_definitions()
                    end, '[G]oto [D]efinition')
                    map(
                        event,
                        'grD',
                        vim.lsp.buf.declaration,
                        '[G]oto [D]eclaration'
                    )
                    map(event, 'gO', function()
                        Snacks.picker.lsp_symbols()
                    end, 'Open Document Symbols')
                    map(event, 'gW', function()
                        Snacks.picker.lsp_workspace_symbols()
                    end, 'Open Workspace Symbols')
                    map(event, 'grt', function()
                        Snacks.picker.lsp_type_definitions()
                    end, '[G]oto [T]ype Definition')
                end,
            })

            vim.diagnostic.config {
                severity_sort = true,
                float = { border = 'rounded', source = 'if_many' },
                signs = vim.g.have_nerd_font
                        and {
                            text = {
                                [vim.diagnostic.severity.ERROR] = '󰅚 ',
                                [vim.diagnostic.severity.WARN] = '󰀪 ',
                                [vim.diagnostic.severity.INFO] = '󰋽 ',
                                [vim.diagnostic.severity.HINT] = '󰌶 ',
                            },
                        }
                    or {},
                virtual_text = {
                    source = 'if_many',
                },
            }

            local capabilities = require('blink.cmp').get_lsp_capabilities()

            local servers = {
                lua_ls = {
                    on_init = function(client)
                        client.server_capabilities.documentFormattingProvider =
                            false -- Disable formatting (formatting is done by stylua)
                    end,
                    ---@type lspconfig.settings.lua_ls
                    settings = {
                        Lua = {
                            format = { enable = false }, -- Disable formatting (formatting is done by stylua)
                        },
                    },
                },
                nixd = {},
                ty = {},
                ruff = {},
                gopls = {},
                rust_analyzer = {},
                clangd = {},
                tsc = {},
                bashls = {},
                biome = {},
                vue_ls = {},
                taplo = {},
                elixirls = {},
                texlab = {},
                marksman = {
                    cmd_env = { DOTNET_SYSTEM_GLOBALIZATION_INVARIANT = '1' },
                },
                hls = {},
                roslyn_ls = {},
            }

            for name, config in pairs(servers) do
                config.capabilities = vim.tbl_deep_extend(
                    'force',
                    {},
                    capabilities,
                    config.capabilities or {}
                )
                vim.lsp.config(name, config)
                vim.lsp.enable(name)
            end
        end,
    },

    { -- Autoformat
        'stevearc/conform.nvim',
        event = { 'BufWritePre' },
        cmd = { 'ConformInfo' },
        keys = {
            {
                '<leader>f',
                function()
                    require('conform').format {
                        async = true,
                    }
                end,
                mode = '',
                desc = '[F]ormat buffer',
            },
        },
        opts = {
            formatters_by_ft = {
                lua = { 'stylua' },
                python = { 'ruff_fix', 'ruff_format' },
                go = { 'goimports', 'gofmt' },
                rust = { 'rustfmt' },
                c = { 'clang-format' },
                cpp = { 'clang-format' },
                cs = { 'csharpier' },
                nix = { 'alejandra' },
                bash = { 'shfmt' },
                sh = { 'shfmt' },
                elixir = { 'mix' },
                latex = { 'tex-fmt' },
                haskell = { 'fourmolu' },
                javascript = { 'biome' },
                javascriptreact = { 'biome' },
                typescript = { 'biome' },
                typescriptreact = { 'biome' },
                json = { 'biome' },
                jsonc = { 'biome' },
                css = { 'biome' },
                vue = { 'biome' },
                toml = { 'taplo' },
            },

            notify_on_error = false,
            format_on_save = {
                timeout_ms = 500,
                lsp_format = 'fallback',
            },
            default_format_opts = {
                timeout_ms = 500,
                lsp_format = 'fallback',
            },
        },
    },
    { -- Autocompletion
        'saghen/blink.cmp',
        event = 'VimEnter',
        version = '1.*',
        dependencies = {
            'rafamadriz/friendly-snippets',
        },
        opts = {
            keymap = {
                preset = 'default',
                ['<Tab>'] = {},
                ['<S-Tab>'] = {},
            },
            appearance = {
                nerd_font_variant = 'mono',
            },
            completion = {
                documentation = { auto_show = true, auto_show_delay_ms = 500 },
            },
            sources = {
                default = {
                    'lazydev',
                    'lsp',
                    'path',
                    'snippets',
                    'buffer',
                },
                providers = {
                    lazydev = {
                        name = 'LazyDev',
                        module = 'lazydev.integrations.blink',
                        score_offset = 100,
                    },
                },
            },
            fuzzy = { implementation = 'prefer_rust_with_warning' },
            signature = { enabled = true },
        },
    },
}
