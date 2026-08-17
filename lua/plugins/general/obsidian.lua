return
{
  "epwalsh/obsidian.nvim",
  version = "*", -- recommended, use latest release instead of latest commit
  dependencies = {
    -- Required.
    "nvim-lua/plenary.nvim",
  },
  config = function()
    require("obsidian").setup({
      ui = { enable = false, },
      attachments = { img_folder = "assets/imgs" },
      dir = "~/dev/notes/",
      new_notes_location = "current_dir",
      open_app_foreground = false,
      follow_url_func = function(url)
        -- Open the URL in the default web browser.
        vim.fn.jobstart({ "xdg-open", url }) -- linux
      end,
      -- workspaces = {
      --   {
      --     name = "notes",
      --     path = "~/Documents",
      --   },
      -- },

      -- see below for full list of options 👇
    })
  end,
}
