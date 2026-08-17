return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 1000,

  config = function()
    require("catppuccin").setup({
      flavour = "mocha",

      transparent_background = false,

      integrations = {
        cmp = true,
        gitsigns = true,
        nvimtree = true,
        treesitter = true,
        notify = true,

        mini = {
          enabled = true,
          indentscope_color = "",
        },

        noice = true,
        which_key = true,
        telescope = true,
        mason = true,
        alpha = true,
        bufferline = true,
      },

      custom_highlights = function(colors)
        return {
          MiniIndentscopeSymbol = {
            fg = colors.blue,
          },

          Comment = {
            fg = colors.overlay1,
            style = {
              "italic",
            },
          },

          -- Slightly cleaner floating windows
          NormalFloat = {
            bg = colors.base,
          },

          FloatBorder = {
            fg = colors.surface2,
            bg = colors.base,
          },
        }
      end,
    })

    vim.cmd.colorscheme("catppuccin")
  end,
}
