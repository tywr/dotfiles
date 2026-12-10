return {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
        signs = {
            add          = { text = '┃' },
            change       = { text = '┇' },
            delete       = { text = '┃' },
            topdelete    = { text = '┗' },
            bottomdelete    = { text = '┏' },
            changedelete = { text = '~' },
            untracked    = { text = '┆' },
        },
        signcolumn = true,
        attach_to_untracked = true,
        linehl = false,
        numhl = true,
        on_attach = function(bufnr)
            local gs = require("gitsigns")
            local function map(mode, lhs, rhs, desc)
                vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
            end

            -- Same keys as vim-gitgutter's defaults
            map("n", "]c", function()
                if vim.wo.diff then vim.cmd.normal({ "]c", bang = true }) else gs.nav_hunk("next") end
            end, "Next hunk")
            map("n", "[c", function()
                if vim.wo.diff then vim.cmd.normal({ "[c", bang = true }) else gs.nav_hunk("prev") end
            end, "Previous hunk")
            map("n", "<leader>hs", gs.stage_hunk, "Stage hunk")
            map("n", "<leader>hu", gs.reset_hunk, "Undo hunk")
            map("n", "<leader>hp", gs.preview_hunk, "Preview hunk")
            map({ "o", "x" }, "ih", gs.select_hunk, "Inner hunk")
        end,
    },
}
