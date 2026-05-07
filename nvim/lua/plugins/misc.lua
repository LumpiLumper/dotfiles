
-- Inlay hints and clangd extras
require("clangd_extensions").setup({
    inlay_hints = {
        inline = true,
    },
})

-- Statusline
require("lualine").setup({
    options = {
        theme = "auto",
        section_separators = "",
        component_separators = "|",
    },
    sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = { "filename" },
        lualine_x = { "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
    },
})

-- Indentation guides
require("ibl").setup({
    indent = { char = "│" },
    scope = { enabled = true },
})

-- Auto pairs
require("nvim-autopairs").setup()

-- Integrate autopairs with cmp
local cmp_autopairs = require("nvim-autopairs.completion.cmp")
local cmp = require("cmp")
cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())

-- Commenting
require("Comment").setup()

-- Surround
require("nvim-surround").setup()

