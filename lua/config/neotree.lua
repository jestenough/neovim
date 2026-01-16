local M = {}

function M.setup()
    require("neo-tree").setup({
        enable_git_status = true,
        enable_diagnostics = false,

        default_component_configs = {
            modified      = {
                symbol = "*",
                highlight = "NeoTreeModified",
                align = "right",
            },

            git_status    = {
                symbols = {
                    added     = "A",
                    modified  = "M",
                    deleted   = "D",
                    renamed   = "R",
                    untracked = "U",
                    conflict  = "C",
                    staged    = "",
                    unstaged  = "",
                    ignored   = "",
                },
            },

            renderers     = {
                file = {
                    { "icon" },
                    { "name" },
                    { "git_status" },
                    { "modified" },
                },
                directory = {
                    { "icon" },
                    { "name" },
                    { "git_status" },
                    { "modified" },
                },
            },
            file_size     = { enabled = false },
            type          = { enabled = false },
            last_modified = { enabled = false },
            created       = { enabled = false },
        },

        window = {
            position = "left",
            width = 35,
        },

        filesystem = {
            filtered_items = {
                hide_dotfiles = false,
                hide_gitignored = true,
                hide_hidden = true,
            },
            follow_current_file = { enabled = true },
            use_libuv_file_watcher = true,
        },

        preview = {
            enabled = true,
            position = "right",
            width = 50,
        },
    })
end

return M
