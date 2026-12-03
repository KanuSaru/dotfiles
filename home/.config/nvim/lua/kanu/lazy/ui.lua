local c = require("kanu.palette")

local kanu_lualine = {
    normal  = { a = { fg = c.ground, bg = c.blue, gui = "bold" }, b = { fg = c.bone, bg = c.rule }, c = { fg = c.ash, bg = "NONE" } },
    insert  = { a = { fg = c.ground, bg = c.green, gui = "bold" } },
    visual  = { a = { fg = c.ground, bg = c.violet, gui = "bold" } },
    replace = { a = { fg = c.ground, bg = c.red, gui = "bold" } },
    command = { a = { fg = c.ground, bg = c.yellow, gui = "bold" } },
    inactive = { a = { fg = c.ash, bg = "NONE" }, b = { fg = c.ash, bg = "NONE" }, c = { fg = c.ash, bg = "NONE" } },
}

return {
    { "nvim-tree/nvim-web-devicons", lazy = true, opts = { default = true } },
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        event = "VeryLazy",
        opts = {
            options = {
                theme = kanu_lualine,
                icons_enabled = true,
                component_separators = "",
                section_separators = "",
                globalstatus = true,
            },
            sections = {
                lualine_a = { "mode" },
                lualine_b = { "branch", "diff" },
                lualine_c = { { "filename", path = 1 }, { "diagnostics", symbols = { error = "\u{f057} ", warn = "\u{f071} ", info = "\u{f05a} ", hint = "\u{f0335} " } } },
                lualine_x = { "lsp_status", "filetype" },
                lualine_y = { "progress" },
                lualine_z = { "location" },
            },
        },
    },
    {
        "folke/which-key.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        event = "VeryLazy",
        opts = {
            preset = "modern",
            delay = 400,
            icons = { mappings = true, separator = "➜", group = "+" },
            spec = {
                { "<leader>p", group = "project / find" },
                { "<leader>c", group = "code" },
                { "<leader>h", group = "git hunk" },
            },
        },
    },
}
