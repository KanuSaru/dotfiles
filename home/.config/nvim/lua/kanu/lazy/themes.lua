-- Your previous themes stay available (loaded only when you pick one with :colorscheme)
return {
    { "catppuccin/nvim", name = "catppuccin", lazy = true },
    { "shaunsingh/nord.nvim", lazy = true },
    { "AlexvZyl/nordic.nvim", lazy = true },
    { "sam4llis/nvim-tundra", lazy = true },
    { "rebelot/kanagawa.nvim", lazy = true },
    { "oskarnurm/koda.nvim", lazy = true },
    { "zenbones-theme/zenbones.nvim", dependencies = { "rktjmp/lush.nvim" }, lazy = true },
    {
        "xiyaowong/transparent.nvim",
        lazy = false,
        opts = {
            groups = {
                "Normal", "NormalNC", "Comment", "Constant", "Special", "Identifier",
                "Statement", "PreProc", "Type", "Underlined", "Todo", "String", "Function",
                "Conditional", "Repeat", "Operator", "Structure", "LineNr", "NonText",
                "SignColumn", "CursorLine", "CursorLineNr", "StatusLine", "StatusLineNC",
                "EndOfBuffer",
            },
        },
    },
}
