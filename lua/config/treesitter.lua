require("nvim-treesitter.configs").setup({
    ensure_installed = {
        "lua",
        "vim",
        "go",
        "javascript",
        "typescript",
        "python"
    },
    highlight = { enable = false },
})
