local group = vim.api.nvim_create_augroup("AutoSaveAndFormat", { clear = true })

vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost" }, {
    group = group,
    callback = function()
        if vim.bo.buftype ~= "" then return end

        if vim.bo.modified and vim.bo.modifiable and vim.fn.expand("%") ~= "" then
            vim.cmd("silent! write")
        end
    end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
    group = group,
    pattern = {
        "*.lua",
        "*.py",
        "*.go",
        "*.js",
        "*.ts",
        "*.tsx",
        "*.json",
        "*.yaml",
        "*.yml"
    },
    callback = function(args)
        pcall(vim.lsp.buf.format, {
            bufnr = args.buf,
            timeout_ms = 2000,
        })
    end,
})
