-- Language servers installed by Mason (names are nvim-lspconfig names)
local servers = {
    "ts_ls", "eslint", "html", "cssls", "tailwindcss", "jsonls", -- web
    "pyright", "ruff",                                            -- python
    "clangd", "lua_ls", "bashls", "dockerls",                     -- other projects
}

-- Formatters / tools installed by Mason
local tools = { "prettierd", "stylua", "clang-format", "shfmt", "tree-sitter-cli" }

return {
    {
        "mason-org/mason.nvim",
        lazy = false,
        opts = { ui = { border = "rounded" } },
    },
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        dependencies = { "mason-org/mason.nvim" },
        lazy = false,
        opts = { ensure_installed = tools },
    },
    {
        "neovim/nvim-lspconfig",
        lazy = false,
        dependencies = {
            "mason-org/mason.nvim",
            { "mason-org/mason-lspconfig.nvim", opts = {
                ensure_installed = servers,
                automatic_enable = { exclude = { "stylua" } }, -- stylua is used as a formatter via conform
            } },
            "saghen/blink.cmp",
        },
        config = function()
            vim.lsp.config("*", {
                capabilities = require("blink.cmp").get_lsp_capabilities(),
            })

            vim.lsp.config("lua_ls", {
                settings = { Lua = { workspace = { checkThirdParty = false } } },
            })

            -- Only start Tailwind in projects that use it (config file or package.json dependency)
            vim.lsp.config("tailwindcss", {
                root_dir = function(buf, on_dir)
                    local path = vim.api.nvim_buf_get_name(buf)
                    local cfg = vim.fs.find(function(name)
                        return name:match("^tailwind%.config%.") ~= nil
                    end, { path = path, upward = true })[1]
                    if cfg then return on_dir(vim.fs.dirname(cfg)) end
                    local pkg = vim.fs.find("package.json", { path = path, upward = true })[1]
                    if pkg then
                        local f = io.open(pkg)
                        local text = f and f:read("*a") or ""
                        if f then f:close() end
                        if text:find('"tailwindcss"', 1, true) then return on_dir(vim.fs.dirname(pkg)) end
                    end
                end,
            })

            -- Godot runs its own GDScript server while the editor is open (port 6005)
            vim.lsp.enable("gdscript")

            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("kanu_lsp", { clear = true }),
                callback = function(args)
                    local map = function(keys, fn, desc)
                        vim.keymap.set("n", keys, fn, { buffer = args.buf, desc = desc })
                    end
                    map("gd", vim.lsp.buf.definition, "Go to definition")
                    map("gD", vim.lsp.buf.declaration, "Go to declaration")
                    map("<leader>cr", vim.lsp.buf.rename, "Rename symbol")
                    map("<leader>ca", vim.lsp.buf.code_action, "Code action")
                    map("<leader>cs", function() require("telescope.builtin").lsp_document_symbols() end, "Document symbols")
                    map("<leader>cR", function() require("telescope.builtin").lsp_references() end, "References")
                    -- Built in on Neovim 0.11+: K (hover), grn, gra, grr, gri, [d / ]d
                end,
            })
        end,
    },
    -- Makes lua_ls understand Neovim's API when editing this config
    { "folke/lazydev.nvim", ft = "lua", opts = {} },
}
