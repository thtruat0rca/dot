vim.pack.add({
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})

require("nvim-treesitter").install({
    "c",
    "cpp",
    "make",
    "cmake",
    "comment",

    "json",
    "yaml",
    "toml",

    "bash",
    "markdown",
    "markdown_inline",

    "lua",
    "vim",
    "vimdoc",
})

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("TreesitterStart", { clear = true }),
    callback = function(ev)
        local lang = vim.treesitter.language.get_lang(ev.match)
        if not lang or not vim.treesitter.language.add(lang) then
            return
        end
        vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
})

local hooks = function(ev)
    if ev.data.spec.name == "nvim-treesitter" and (ev.data.kind == "install" or ev.data.kind == "update") then
        vim.cmd("TSUpdate")
    end
end
vim.api.nvim_create_autocmd("PackChanged", { callback = hooks })
