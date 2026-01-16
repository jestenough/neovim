require("telescope").setup({
    defaults = {
        preview = {
            treesitter = false,
        },
        layout_config = {
            prompt_position = "top",
        },
        sorting_strategy = "ascending",
    },
})
