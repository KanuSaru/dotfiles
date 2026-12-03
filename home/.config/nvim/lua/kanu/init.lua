require("kanu.set")
require("kanu.remap")
require("kanu.lazy_init")

vim.cmd.colorscheme("kanu")

-- Diagnostics
vim.diagnostic.config({
    severity_sort = true,
    virtual_text = { prefix = "■", spacing = 2 },
    float = { border = "rounded", source = true },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "\u{f057}",
            [vim.diagnostic.severity.WARN] = "\u{f071}",
            [vim.diagnostic.severity.INFO] = "\u{f05a}",
            [vim.diagnostic.severity.HINT] = "\u{f0335}",
        },
    },
})

-- Briefly highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
    group = vim.api.nvim_create_augroup("kanu_yank", { clear = true }),
    callback = function() vim.hl.on_yank({ timeout = 150 }) end,
})
