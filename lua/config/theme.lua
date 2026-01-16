require("flexoki").setup({
    transparent = false,
    dim_inactive = false,
})

vim.cmd.colorscheme("flexoki-dark")

vim.api.nvim_create_augroup("CustomCommentColor", { clear = true })
vim.api.nvim_create_autocmd("VimEnter", {
    group = "CustomCommentColor",
    callback = function()
        vim.cmd("hi Comment guifg=#2ea542")
    end,
})
