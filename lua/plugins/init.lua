local M = {}

function M.setup()
    local ok, packer = pcall(require, "packer")
    if not ok then
        vim.notify("packer.nvim not found", vim.log.levels.ERROR)
        return
    end

    packer.startup(function(use)
        use("wbthomason/packer.nvim")

        use 'wakatime/vim-wakatime'

        require("plugins.lsp")(use)
        require("plugins.lang")(use)
        require("plugins.ui")(use)
        require("plugins.term")(use)
    end)
end

return M
