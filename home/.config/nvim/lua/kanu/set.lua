local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.cursorlineopt = "number"   -- highlight only the line number (background stays transparent)

opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

opt.wrap = false
opt.scrolloff = 8
opt.signcolumn = "yes"
opt.colorcolumn = "80"

opt.swapfile = false
opt.backup = false
opt.undofile = true             -- persistent undo across sessions

opt.hlsearch = false
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true

opt.termguicolors = true
opt.updatetime = 250
opt.timeoutlen = 400
opt.splitright = true
opt.splitbelow = true
opt.clipboard = "unnamedplus"   -- share the system clipboard
opt.mouse = "a"
opt.showmode = false            -- lualine already shows the mode
opt.winborder = "rounded"

-- 2-space indent for web languages and Lua
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("kanu_indent", { clear = true }),
    pattern = { "javascript", "javascriptreact", "typescript", "typescriptreact",
                "html", "css", "scss", "json", "jsonc", "yaml", "lua", "markdown" },
    callback = function()
        vim.opt_local.tabstop = 2
        vim.opt_local.softtabstop = 2
        vim.opt_local.shiftwidth = 2
    end,
})
