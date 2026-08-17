return {
    "HakonHarnes/img-clip.nvim",
    -- event = "VeryLazy",
    config = function ()
        require("img-clip").setup({
            opts = {

            },
            keys = {
                { "<leader>x", "<cmd>PasteImage<cr>", desc = "Paste image from system clipboard" },
            },
        })
    end
}
