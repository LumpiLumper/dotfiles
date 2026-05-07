
require("nvim-treesitter.configs").setup({
    ensure_installed = { "cpp", "python", "lua", "cmake", "yaml", "bash" },
    auto_install = true,
    highlight = {
        enable = true,
    },
    indent = {
        enable = true,
    },
})
