return {
    { "psliwka/vim-smoothie",      lazy = false },
    { "svermeulen/vim-subversive", lazy = false },
    { "tpope/vim-sensible",        lazy = false },
    {
        "kylechui/nvim-surround",
        event = "VeryLazy",
        config = function()
            require("nvim-surround").setup({})
        end
    },
}
