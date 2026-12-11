-- 自动跳转到上次编辑的位置
vim.api.nvim_create_autocmd("BufReadPost",{
    command = [[
        if line("'\"") > 0 && line("'\"") <= line("$") |
        exe "normal! g`\"" |
        endif
    ]]
})

-- Markdown 只做视觉折行，并为渲染图标预留标记栏。
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.textwidth = 0
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.signcolumn = "yes"
  end,
})
