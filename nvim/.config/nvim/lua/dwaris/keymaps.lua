vim.g.mapleader = ' '

vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.keymap.set(
    't',
    '<Esc><Esc>',
    '<C-\\><C-n>',
    { desc = 'Exit terminal mode' }
)

-- Centered jumps
vim.keymap.set('n', '<C-d>', '<C-d>zz')
vim.keymap.set('n', '<C-u>', '<C-u>zz')
vim.keymap.set('n', 'n', 'nzzzv')
vim.keymap.set('n', 'N', 'Nzzzv')

-- Visual move lines & paste without yanking
vim.keymap.set('x', 'J', ":m '>+1<CR>gv=gv", { desc = 'Move selection down' })
vim.keymap.set('x', 'K', ":m '<-2<CR>gv=gv", { desc = 'Move selection up' })
vim.keymap.set(
    'x',
    '<leader>p',
    '"_dP',
    { desc = 'Paste without overwriting yank' }
)

-- Window navigation
vim.keymap.set('n', '<leader>wh', '<C-w>h', { desc = '[W]indow [H] left' })
vim.keymap.set('n', '<leader>wj', '<C-w>j', { desc = '[W]indow [J] down' })
vim.keymap.set('n', '<leader>wk', '<C-w>k', { desc = '[W]indow [K] up' })
vim.keymap.set('n', '<leader>wl', '<C-w>l', { desc = '[W]indow [L] right' })
vim.keymap.set(
    'n',
    '<leader>wv',
    '<C-w>v',
    { desc = '[W]indow split [V]ertical' }
)
vim.keymap.set(
    'n',
    '<leader>ws',
    '<C-w>s',
    { desc = '[W]indow split [S]horizontal' }
)
vim.keymap.set('n', '<leader>wc', '<C-w>c', { desc = '[W]indow [C]lose' })
vim.keymap.set('n', '<leader>wo', '<C-w>o', { desc = '[W]indow [O]nly' })

vim.keymap.set(
    'n',
    '<leader>q',
    vim.diagnostic.setloclist,
    { desc = 'Open diagnostic [Q]uickfix list' }
)

-- Copy file paths for agents
local function yank_path(mod, with_lines)
    local path = vim.fn.expand(mod)
    if path == '' then
        return
    end
    if with_lines then
        local l1, l2 = vim.fn.line 'v', vim.fn.line '.'
        local s, e = math.min(l1, l2), math.max(l1, l2)
        path = s == e and (path .. ':' .. s) or (path .. ':' .. s .. '-' .. e)
        vim.api.nvim_input '<Esc>'
    end
    vim.fn.setreg('+', path)
    vim.notify(path)
end

vim.keymap.set('n', '<leader>yf', function()
    yank_path '%:.'
end, { desc = '[Y]ank relative [F]ile path' })
vim.keymap.set('x', '<leader>yf', function()
    yank_path('%:.', true)
end, { desc = '[Y]ank relative [F]ile + lines' })
vim.keymap.set('n', '<leader>yp', function()
    yank_path '%:p'
end, { desc = '[Y]ank absolute [P]ath' })
