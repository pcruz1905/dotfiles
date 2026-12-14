return {
    {
        "mrcjkb/rustaceanvim",
        version = "^9",
        lazy = false,
    },

    {
        "saecki/crates.nvim",
        tag = "stable",
        event = { "BufRead Cargo.toml" },
        opts = {},
    },
}
