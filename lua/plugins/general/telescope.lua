return {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",

    dependencies = {
        "nvim-lua/plenary.nvim",
        {
            "nvim-telescope/telescope-fzf-native.nvim",
            build = "make",
        },
    },

    config = function()
        local telescope = require("telescope")
        local actions = require("telescope.actions")
        local themes = require("telescope.themes")
        local icons = require("utils.icons")

        telescope.setup({
            defaults = {
                prompt_prefix = icons.ui.Telescope .. " ",
                selection_caret = icons.ui.Forward .. " ",
                entry_prefix = "  ",

                path_display = { "smart" },

                layout_strategy = "horizontal",

                layout_config = {
                    horizontal = {
                        preview_width = 0.55,
                    },
                    width = 0.90,
                    height = 0.85,
                },

                winblend = 0,

                file_ignore_patterns = {
                    "^.git/",
                    "node_modules/",
                    "__pycache__/",
                    "%.o",
                    "%.obj",
                    "%.exe",
                    "%.dll",
                },

                vimgrep_arguments = {
                    "rg",
                    "--color=never",
                    "--no-heading",
                    "--with-filename",
                    "--line-number",
                    "--column",
                    "--smart-case",
                    "--hidden",
                    "--glob=!.git/",
                },

                mappings = {
                    i = {
                        ["<C-j>"] = actions.move_selection_next,
                        ["<C-k>"] = actions.move_selection_previous,

                        ["<C-n>"] = actions.cycle_history_next,
                        ["<C-p>"] = actions.cycle_history_prev,
                    },

                    n = {
                        ["j"] = actions.move_selection_next,
                        ["k"] = actions.move_selection_previous,

                        ["q"] = actions.close,
                        ["<Esc>"] = actions.close,
                    },
                },
            },

            pickers = {
                find_files = themes.get_dropdown({
                    hidden = true,
                    previewer = false,
                }),

                live_grep = themes.get_dropdown(),

                grep_string = themes.get_dropdown(),

                buffers = themes.get_dropdown({
                    previewer = false,
                    initial_mode = "normal",

                    mappings = {
                        i = {
                            ["<C-d>"] = actions.delete_buffer,
                        },
                        n = {
                            ["dd"] = actions.delete_buffer,
                        },
                    },
                }),

                colorscheme = {
                    enable_preview = true,
                },

                lsp_references = themes.get_dropdown({
                    initial_mode = "normal",
                }),

                lsp_definitions = themes.get_dropdown({
                    initial_mode = "normal",
                }),

                lsp_declarations = themes.get_dropdown({
                    initial_mode = "normal",
                }),

                lsp_implementations = themes.get_dropdown({
                    initial_mode = "normal",
                }),

                lsp_document_symbols = themes.get_dropdown({
                    initial_mode = "insert",
                }),

                lsp_workspace_symbols = themes.get_dropdown({
                    initial_mode = "insert",
                }),
            },

            extensions = {
                fzf = {
                    fuzzy = true,
                    override_generic_sorter = true,
                    override_file_sorter = true,
                    case_mode = "smart_case",
                },
            },
        })

        pcall(telescope.load_extension, "fzf")
    end,
}
