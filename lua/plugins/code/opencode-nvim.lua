return {
  {
    "nickjvandyke/opencode.nvim",
    branch = "main",
    event = "VeryLazy",

    config = function()
      vim.g.opencode_opts = {
        server = {
          connect = true,
          start = function()
            vim.cmd("vsplit term://opencode")
            vim.cmd("wincmd p")
          end,
        },
      }
    end,
  },
}
