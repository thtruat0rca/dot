vim.pack.add({
    "https://github.com/folke/snacks.nvim",
    "https://github.com/windwp/nvim-autopairs",
})

-- Snacks setup
require("snacks").setup({
    indent = {
        enabled = true,
        char = "┊",
        scope = {
            enabled = true,
        },
    },
    statuscolumn = {
        enabled = true,
        left = { "mark", "sign" },
        right = { "fold", "git" },
    },
})

-- Autopairs setup
require("nvim-autopairs").setup({
    check_ts = true,
    ts_config = {
        lua = { "string" },
        c = { "string_literal" },
        cpp = { "string_literal" },
    },
    disable_filetype = { "oil" },
})
