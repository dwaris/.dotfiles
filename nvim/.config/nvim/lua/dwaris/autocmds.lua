local function augroup(name)
    return vim.api.nvim_create_augroup('dwaris-' .. name, { clear = true })
end

vim.api.nvim_create_autocmd(
    { 'FocusGained', 'TermClose', 'TermLeave', 'BufEnter', 'CursorHold' },
    {
        group = augroup 'checktime',
        callback = function()
            if vim.o.buftype ~= 'nofile' and vim.fn.mode() ~= 'c' then
                vim.cmd 'checktime'
            end
        end,
    }
)

vim.api.nvim_create_autocmd('FileChangedShellPost', {
    group = augroup 'checktime-notify',
    callback = function()
        vim.notify('Reloaded: ' .. vim.fn.expand '%:.')
    end,
})

vim.api.nvim_create_autocmd({ 'BufWinEnter', 'WinEnter', 'FileType' }, {
    group = augroup 'winbar',
    callback = function()
        local show = vim.bo.buftype == ''
            and vim.api.nvim_buf_get_name(0) ~= ''
            and vim.api.nvim_win_get_config(0).relative == ''
        vim.wo.winbar = show and '%=%f %m ' or ''
    end,
})

vim.api.nvim_create_autocmd('TextYankPost', {
    group = augroup 'highlight-yank',
    callback = function()
        vim.hl.on_yank()
    end,
})
