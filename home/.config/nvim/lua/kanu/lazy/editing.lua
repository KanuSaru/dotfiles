return {
    { "windwp/nvim-autopairs", event = "InsertEnter", opts = { check_ts = true } },
    {
        -- Quick-jump between the handful of files you're working on
        "ThePrimeagen/harpoon",
        branch = "harpoon2",
        dependencies = { "nvim-lua/plenary.nvim" },
        keys = {
            { "<leader>a", function() require("harpoon"):list():add() end, desc = "Harpoon file" },
            { "<C-e>", function() local h = require("harpoon"); h.ui:toggle_quick_menu(h:list()) end, desc = "Harpoon menu" },
            { "<leader>1", function() require("harpoon"):list():select(1) end, desc = "Harpoon 1" },
            { "<leader>2", function() require("harpoon"):list():select(2) end, desc = "Harpoon 2" },
            { "<leader>3", function() require("harpoon"):list():select(3) end, desc = "Harpoon 3" },
            { "<leader>4", function() require("harpoon"):list():select(4) end, desc = "Harpoon 4" },
        },
        config = function() require("harpoon"):setup() end,
    },
    { "mbbill/undotree", keys = { { "<leader>u", vim.cmd.UndotreeToggle, desc = "Undo tree" } } },
}
