return {
    {
        "saghen/blink.cmp",
        -- v1 releases ship a prebuilt fuzzy library. v2 (main) must be
        -- compiled locally, and the cargo build doesn't load on this macOS.
        version = "1.*",
        opts = {
            keymap = {
                ['<C-e>'] = false,
                ['<Tab>'] = { 'accept', 'fallback' },
                ['<Up>'] = { 'select_prev', 'fallback' },
                ['<Down>'] = { 'select_next', 'fallback' },
                ['<cr>'] = { 'accept', 'fallback' },
            },
        },
    }
    -- { 'hrsh7th/nvim-cmp' },
    -- { 'L3MON4D3/LuaSnip' },
    -- { "hrsh7th/cmp-buffer" }, -- source for text in buffer
    -- { "hrsh7th/cmp-path" },   -- source for file system paths
}
