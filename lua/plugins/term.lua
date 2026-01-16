return function(use)
    use({
        "akinsho/toggleterm.nvim",
        tag = "*",
        config = function()
            require("config.toggleterm")
        end,
    })
end
