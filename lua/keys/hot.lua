require('keys/alias')

-- Exit insert mode
i_mode("<C-k>", "<Esc>")

-- Save / quit
n_mode("<leader>w", ":w<CR>")
n_mode("<leader>q", ":q<CR>")
n_mode("<leader>Q", ":qa!<CR>")

-- Clear search highlight
n_mode("<leader>h", ":nohlsearch<CR>")

-- Better window navigation
n_mode("<C-h>", "<C-w>h")
n_mode("<C-j>", "<C-w>j")
n_mode("<C-k>", "<C-w>k")
n_mode("<C-l>", "<C-w>l")

-- Resize windows
n_mode("<C-Up>", ":resize +2<CR>")
n_mode("<C-Down>", ":resize -2<CR>")
n_mode("<C-Left>", ":vertical resize -2<CR>")
n_mode("<C-Right>", ":vertical resize +2<CR>")

-- LSP
n_mode("gd", vim.lsp.buf.definition)
n_mode("gD", vim.lsp.buf.declaration)
n_mode("gi", vim.lsp.buf.implementation)
n_mode("gr", vim.lsp.buf.references)

n_mode("K", vim.lsp.buf.hover)
n_mode("<leader>rn", vim.lsp.buf.rename)
n_mode("<leader>ca", vim.lsp.buf.code_action)
n_mode("<leader>f", function()
    vim.lsp.buf.format({ async = true })
end)

-- Diagnostics
n_mode("[d", vim.diagnostic.goto_prev)
n_mode("]d", vim.diagnostic.goto_next)
n_mode("<leader>z", vim.diagnostic.open_float)

-- Toggle terminal
n_mode("<leader>t", ":ToggleTerm<CR>")

-- Escape terminal mode
t_mode("<Esc>", [[<C-\><C-n>]])

-- Neo-tree
n_mode("<leader>e", "<cmd>Neotree toggle<CR>")
n_mode("<leader>o", "<cmd>Neotree focus<CR>")

-- Telescope
n_mode("<leader>ff", "<cmd>Telescope find_files<CR>")
n_mode("<leader>fg", "<cmd>Telescope live_grep<CR>")
n_mode("<leader>fb", "<cmd>Telescope buffers<CR>")
n_mode("<leader>fh", "<cmd>Telescope help_tags<CR>")

-- Theme
local dark_theme = "nightfox"
local light_theme = "dayfox"

vim.keymap.set("n", "<leader>th", function()
    if vim.g.colors_name == dark_theme then
        vim.cmd("colorscheme " .. light_theme)
    else
        vim.cmd("colorscheme " .. dark_theme)
    end
end, { desc = "Toggle Nightfox light/dark" })
