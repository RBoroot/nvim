return {
    "catgoose/nvim-colorizer.lua",
    event = "BufReadPre",
    opts = { -- set to setup table
    },
    setup = function ()
        require("colorizer").setup({})
    end
}
