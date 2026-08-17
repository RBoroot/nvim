return {
    {
        "nvim-tree/nvim-tree.lua",

        cmd = {
            "NvimTreeToggle",
            "NvimTreeOpen",
            "NvimTreeFindFile",
        },

        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },

        config = function()
            vim.g.loaded_netrw = 1
            vim.g.loaded_netrwPlugin = 1
            vim.g.nvim_tree_respect_buf_cwd = 1

            require("nvim-tree").setup({
                sync_root_with_cwd = true,

                respect_buf_cwd = true,

                update_focused_file = {
                    enable = true,
                    update_root = true,
                },

                sort = {
                    sorter = "name",
                },

                view = {
                    width = 35,
                    preserve_window_proportions = true,
                    signcolumn = "no",
                },

                renderer = {
                    group_empty = true,

                    indent_markers = {
                        enable = true,
                    },
                },

                diagnostics = {
                    enable = true,
                    show_on_dirs = true,
                },

                git = {
                    enable = true,
                    ignore = false,
                },

                filters = {
                    dotfiles = false,
                    custom = {
                        ".git",
                        "node_modules",
                    },
                },
            })
        end,
    },
}
