local parsers = {
    -- web
    "javascript", "typescript", "tsx", "jsdoc", "html", "css", "scss", "json", "json5",
    -- python
    "python",
    -- from your other projects: C++ (learncpp), Lua (LÖVE / nvim), GDScript (Godot), shell, docker
    "c", "cpp", "lua", "luadoc", "gdscript", "godot_resource", "gdshader", "bash", "dockerfile",
    -- everyday
    "markdown", "markdown_inline", "yaml", "toml", "regex", "query", "vim", "vimdoc",
    "gitcommit", "git_rebase", "gitignore", "diff",
}

return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter").install(parsers)
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("kanu_treesitter", { clear = true }),
                callback = function(args)
                    if pcall(vim.treesitter.start, args.buf) then
                        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    end
                end,
            })
        end,
    },
    -- Auto-close and rename HTML/JSX tags
    { "windwp/nvim-ts-autotag", event = { "BufReadPre", "BufNewFile" }, opts = {} },
}
