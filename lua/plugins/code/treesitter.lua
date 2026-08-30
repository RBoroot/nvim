return {
    {
        "nvim-treesitter/nvim-treesitter",

        build = ":TSUpdate",
        lazy = false,

        config = function()
            require("nvim-treesitter").install({
                "c",
                "cpp",
                "lua",
                "vim",
                "vimdoc",
                "query",
                "cmake",
                "glsl",
                "css",
                "html",
                "javascript",
                "make",
                "typescript",
                "markdown",
                "markdown_inline",
            })

            vim.api.nvim_create_autocmd("FileType", {
                pattern = {
                    "c",
                    "cpp",
                    "lua",
                    "vim",
                    "vimdoc",
                    "query",
                    "cmake",
                    "glsl",
                    "css",
                    "html",
                    "javascript",
                    "make",
                    "typescript",
                    "markdown",
                    "markdown_inline",
                },

                callback = function(args)
                    pcall(vim.treesitter.start, args.buf)
                end,
            })

        end,
    },

    {
        "nvim-treesitter/nvim-treesitter-textobjects",

        branch = "main",

        dependencies = {
            "nvim-treesitter/nvim-treesitter",
        },

        config = function()
            require("nvim-treesitter-textobjects").setup({
                select = {
                    lookahead = true,

                    selection_modes = {
                        ["@parameter.outer"] = "v",
                        ["@function.outer"] = "V",
                        ["@class.outer"] = "<C-v>",
                    },

                    include_surrounding_whitespace = true,
                },
            })

            local select = require("nvim-treesitter-textobjects.select")

            vim.keymap.set({ "x", "o" }, "af", function()
                select.select_textobject("@function.outer", "textobjects")
            end, { desc = "Select outer function" })

            vim.keymap.set({ "x", "o" }, "if", function()
                select.select_textobject("@function.inner", "textobjects")
            end, { desc = "Select inner function" })

            vim.keymap.set({ "x", "o" }, "ac", function()
                select.select_textobject("@class.outer", "textobjects")
            end, { desc = "Select outer class" })

            vim.keymap.set({ "x", "o" }, "ic", function()
                select.select_textobject("@class.inner", "textobjects")
            end, { desc = "Select inner class" })

            vim.keymap.set({ "x", "o" }, "as", function()
                select.select_textobject("@local.scope", "locals")
            end, { desc = "Select scope" })
        end,
    },
}
