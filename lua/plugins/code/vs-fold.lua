return {
    "RBoroot/vs-fold.nvim",
    lazy = false,           -- load at startup so fold queries/options are ready before files open

    config = function()
        local icons = require("utils.icons").diagnostics
        require("vs-fold").setup({
            foldtext_style = "vs",
            foldmarkers = true,
            foldinner = " ",
            foldcolumn = "auto:1",
            foldnestmax = 5,
            foldlevel = 99,
            diagnostics_icons = {
                [vim.diagnostic.severity.ERROR] = icons.Error,
                [vim.diagnostic.severity.WARN] = icons.Warning,
                [vim.diagnostic.severity.INFO] = icons.Information,
                [vim.diagnostic.severity.HINT] = icons.Hint,
            },
        })
    end,
}
