local map = vim.keymap.set

local default_opts = {
    noremap = true,
    silent = true
}

function n_mode(key, rhs, opts)
    map("n", key, rhs, opts or default_opts)
end

function i_mode(key, rhs, opts)
    map("i", key, rhs, opts or default_opts)
end

function v_mode(key, rhs, opts)
    map("v", key, rhs, opts or default_opts)
end

function t_mode(key, rhs, opts)
    map("t", key, rhs, opts or default_opts)
end
