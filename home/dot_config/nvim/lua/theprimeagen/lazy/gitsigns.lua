return {
    "lewis6991/gitsigns.nvim",
    opts = {
        on_attach = function(bufnr)
            local gitsigns = require("gitsigns")
            local opts = { buffer = bufnr }

            vim.keymap.set("n", "]c", function()
                if vim.wo.diff then
                    vim.cmd.normal({ "]c", bang = true })
                else
                    gitsigns.nav_hunk("next")
                end
            end, opts)
            vim.keymap.set("n", "[c", function()
                if vim.wo.diff then
                    vim.cmd.normal({ "[c", bang = true })
                else
                    gitsigns.nav_hunk("prev")
                end
            end, opts)
            vim.keymap.set("n", "<leader>hp", gitsigns.preview_hunk, opts)
            vim.keymap.set("n", "<leader>hb", function()
                gitsigns.blame_line({ full = true })
            end, opts)
        end,
    },
}
