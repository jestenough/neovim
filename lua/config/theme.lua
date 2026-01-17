require("nightfox").setup({
    options = {
        transparent = false,
        styles = {
            comments = "italic",
            keywords = "bold",
            types = "italic",
        },
    },
})
vim.cmd("colorscheme dayfox")

vim.api.nvim_create_augroup("CustomCommentColor", { clear = true })
vim.api.nvim_create_autocmd("VimEnter", {
    group = "CustomCommentColor",
    callback = function()
        vim.cmd("hi Comment guifg=#2ea542")
    end,
})
