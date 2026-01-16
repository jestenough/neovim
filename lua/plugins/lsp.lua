return function(use)
    -- Pin lspconfig to v2.x while using lsp-zero v1
    use({ "neovim/nvim-lspconfig", tag = "v2.0.0" })

    -- Trouble + icons
    use({
        "folke/trouble.nvim",
        requires = { "kyazdani42/nvim-web-devicons" },
        config = function()
            require("trouble").setup({})
        end,
    })
end
