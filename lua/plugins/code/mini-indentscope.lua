return {
  "echasnovski/mini.indentscope",
  version = false,

  dependencies = {
    "echasnovski/mini.bufremove",
  },

  config = function()
    require("mini.indentscope").setup({
      symbol = "│",

      options = {
        try_as_border = true,
      },

      draw = {
        delay = 100,
        animation = function()
          return 0
        end,
      },

      mappings = {
        object_scope = "ii",
        object_scope_with_border = "ai",
        goto_top = "[i",
        goto_bottom = "]i",
      },
    })

    vim.api.nvim_create_autocmd("FileType", {
      pattern = {
        "alpha",
        "help",
        "lazy",
        "NvimTree",
        "oil",
        "mason",
        "notify",
        "better_term",
        "toggleterm",
      },
      callback = function()
        vim.b.miniindentscope_disable = true
      end,
    })

    -- Extra protection for Alpha buffers
    vim.api.nvim_create_autocmd("User", {
      pattern = "AlphaReady",
      callback = function()
        vim.b.miniindentscope_disable = true
      end,
    })
  end,
}
