return {
  {
    "nickjvandyke/opencode.nvim",
    version = "*",
    event = "VeryLazy",

    config = function()
      vim.g.opencode_opts = {
        server = {
          connect = true,
        },
      }
    end,
  },
}