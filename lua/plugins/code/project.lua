return {
  {
    "ahmedkhalf/project.nvim",

    lazy = false,

    config = function()
      require("project_nvim").setup({
        detection_methods = {
          "pattern",
        },

        patterns = {
          ".git",
          "CMakeLists.txt",
        },

        show_hidden = false,

        silent_chdir = true,
      })
    end,
  },
}
