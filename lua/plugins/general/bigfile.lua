return {
  "LunarVim/bigfile.nvim",
  config = function()
    require("bigfile").setup {
      filesize = 10, -- size of the file in MiB, the plugin round file sizes to the closest MiB
      features = {  -- features to disable
        "indent_blankline",
        "illuminate",
        "lsp",
        "treesitter",
        "syntax",
        "matchparen",
        "vimopts",
        "filetype",
      },

      pattern = function(bufnr, filesize_mib)
        -- you can't use `nvim_buf_line_count` because this runs on BufReadPre
        local filetype = vim.filetype.match({ buf = bufnr })
        if filesize_mib >= 10 then
          return true
        end
      end
    }
  end
}
