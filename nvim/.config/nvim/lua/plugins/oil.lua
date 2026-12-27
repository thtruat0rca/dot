vim.pack.add({ "https://github.com/stevearc/oil.nvim" })

local map = require("util").map

require("oil").setup({
    skip_confirm_for_simple_edits = true,

    view_options = {
        show_hidden = true,
        is_always_hidden = function(name)
            return name == ".." or name == ".git"
        end,
    },

    use_default_keymaps = false,
    keymaps = {
        ["<CR>"] = "actions.select",
        ["<BS>"] = "actions.parent",
        ["<Esc>"] = "actions.close",
        -- ["\\v"] = { "actions.select", opts = { vertical = true }, desc = "Open file in vertical split" },
        -- ["\\h"] = { "actions.select", opts = { horizontal = true }, desc = "Open file in horizontal split" },
        -- ["\\t"] = { "actions.select", opts = { tab = true }, desc = "Open file in a new tab" },
        ["\\p"] = { "actions.preview", desc = "Show file preview" },
        ["\\r"] = { "actions.refresh", desc = "File explorer refresh" },
        ["\\?"] = { "actions.show_help", desc = "Show help" },
        ["\\>"] = { "actions.toggle_hidden", desc = "Toggle hidden files/folders" }
    },

    float = {
        max_width = 0.7,
        max_height = 0.7,
        border = "rounded",
    },
})

vim.keymap.set("n", "\\\\", function()
    require("oil").toggle_float()
end, { desc = "Open float file explorer" })
