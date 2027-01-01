return {
    'folke/which-key.nvim',
    event = 'VimEnter',
    opts = {
        spec = {
            { '<leader>s', group = '[S]earch' },
            { '<leader>t', group = '[T]oggle' },
            { '<leader>w', group = '[W]indow' },
            { '<leader>g', group = '[G]it' },
            { '<leader>n', group = '[N]otifications' },
            { '<leader>b', group = '[B]uffer' },
            { '<leader>c', group = '[C]ode' },
            { '<leader>d', group = '[D]ebug' },
            { '<leader>y', group = '[Y]ank for Agent', mode = { 'n', 'x' } },
            { 'gr', group = '[L]SP Actions' },
            { 'gs', group = '[S]urround', mode = { 'n', 'x' } },
        },
    },
}
