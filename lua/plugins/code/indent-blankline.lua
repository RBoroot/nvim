return {
  "lukas-reineke/indent-blankline.nvim",
  main = "ibl",
  --@module "ibl"
  --@type ibl.config
  opts = {},
  config = function()
    require("ibl").setup({
      indent = {
        -- char = "│",
        -- tab_char = "│",
      },
      scope = { enabled = false, },
      exclude = {
        filetypes = {
          "alpha",
          "help",
          "dashboard",
          "NvimTree",
          "lazy",
          "mason",
          "notify",
          "toggleterm",
        },
      },
    })
  end
}
