local lsp = require("lsp-zero")

lsp.preset("recommended")

lsp.ensure_installed({
    "ts_ls",
    "gopls",

    -- Python
    "pyright",
    "ruff",
})

lsp.set_preferences({
    sign_icons = {},
})

lsp.on_attach(function(_, bufnr)
    local opts = { buffer = bufnr, remap = false }
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
end)

lsp.configure("pyright", {
    settings = {
        python = {
            analysis = {
                typeCheckingMode = "basic",
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
            },
        },
    },
})

lsp.setup()

vim.diagnostic.config({
    signs = false,
    virtual_text = true,
    underline = false,
    update_in_insert = false,
})
