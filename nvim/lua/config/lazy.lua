
return {
    -- Mason
    {
        "williamboman/mason.nvim",
        config = function()
            require("mason").setup()
        end,
    },

    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = { "williamboman/mason.nvim", "neovim/nvim-lspconfig" },
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = { "clangd" },
                automatic_installation = true,
            })
            vim.lsp.config("clangd", {})
            vim.lsp.enable("clangd")
        end,
    },

    { "neovim/nvim-lspconfig" },

    -- Completion
    { "hrsh7th/nvim-cmp" },
    { "hrsh7th/cmp-nvim-lsp" },
    { "hrsh7th/cmp-buffer" },
    { "hrsh7th/cmp-path" },

    -- Snippets
    { "L3MON4D3/LuaSnip" },
    { "saadparwaiz1/cmp_luasnip" },

    -- Treesitter
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        -- config = function()
        --     require("nvim-treesitter.configs").setup({
        --         ensure_installed = { "cpp", "python", "lua", "cmake", "yaml", "bash" },
        --         auto_install = true,
        --         highlight = { enable = true },
        --         indent = { enable = true },
        --     })
        -- end,
    },

    -- File tree
    { "nvim-tree/nvim-tree.lua" },
    { "nvim-tree/nvim-web-devicons" },

    -- Git
    { "lewis6991/gitsigns.nvim" },
    { "tpope/vim-fugitive" },

    -- C++ / clangd extras
    { "p00f/clangd_extensions.nvim" },

    -- Telescope
    { "nvim-lua/plenary.nvim" },
    { "nvim-telescope/telescope.nvim" },
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },

    -- Quality of life
    { "nvim-lualine/lualine.nvim" },
    { "lukas-reineke/indent-blankline.nvim" },
    { "windwp/nvim-autopairs" },
    { "numToStr/Comment.nvim" },
    { "kylechui/nvim-surround" },

    -- Colorscheme
    -- { "folke/tokyonight.nvim" },
    {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
        require("catppuccin").setup({ flavour = "mocha" })
        vim.cmd("colorscheme catppuccin")
    end,
},

}

