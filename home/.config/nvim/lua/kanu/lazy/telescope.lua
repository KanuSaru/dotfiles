return {
    "nvim-telescope/telescope.nvim",
    branch = "master",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons",
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    cmd = "Telescope",
    keys = {
        -- Your originals
        { "<leader>pf", function() require("telescope.builtin").find_files() end, desc = "Find files" },
        { "<C-p>", function() require("telescope.builtin").git_files() end, desc = "Find git files" },
        { "<leader>ps", function()
            require("telescope.builtin").grep_string({ search = vim.fn.input("Grep > ") })
        end, desc = "Grep for a string" },
        -- Extras
        { "<leader>pg", function() require("telescope.builtin").live_grep() end, desc = "Live grep" },
        { "<leader>pb", function() require("telescope.builtin").buffers() end, desc = "Open buffers" },
        { "<leader>pd", function() require("telescope.builtin").diagnostics() end, desc = "Diagnostics" },
        { "<leader>ph", function() require("telescope.builtin").help_tags() end, desc = "Help tags" },
        { "<leader>pr", function() require("telescope.builtin").oldfiles() end, desc = "Recent files" },
    },
    config = function()
        require("telescope").setup({
            defaults = {
                prompt_prefix = "› ",
                selection_caret = "› ",
                file_ignore_patterns = { "node_modules/", "%.git/", "__pycache__/", "%.venv/", "dist/", "%.next/" },
            },
        })
        require("telescope").load_extension("fzf")
    end,
}
