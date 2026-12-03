local web = { "prettierd", "prettier", stop_after_first = true }

return {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    keys = {
        { "<leader>f", function() require("conform").format({ async = true, lsp_format = "fallback" }) end,
          mode = { "n", "v" }, desc = "Format file" },
    },
    opts = {
        formatters_by_ft = {
            javascript = web, javascriptreact = web, typescript = web, typescriptreact = web,
            html = web, css = web, scss = web, json = web, jsonc = web, yaml = web, markdown = web,
            python = { "ruff_organize_imports", "ruff_format" },
            lua = { "stylua" },
            c = { "clang-format" }, cpp = { "clang-format" },
            sh = { "shfmt" }, bash = { "shfmt" },
        },
        -- Godot formats GDScript itself; everything else falls back to the LSP
        format_on_save = { timeout_ms = 1000, lsp_format = "fallback" },
    },
}
