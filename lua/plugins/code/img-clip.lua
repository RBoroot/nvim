return {
    "HakonHarnes/img-clip.nvim",

    config = function()
        require("img-clip").setup({
            keys = {
                {
                    "<leader>x",
                    "<cmd>PasteImage<cr>",
                    desc = "Paste image from system clipboard",
                },
            },
        })
    end,
}
