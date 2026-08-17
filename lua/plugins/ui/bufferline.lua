return {
    "akinsho/bufferline.nvim",

    event = "VeryLazy",

    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },

    opts = {
        options = {

            close_command = "bdelete! %d",
            right_mouse_command = "bdelete! %d",

            diagnostics = "nvim_lsp",

            always_show_bufferline = false,

            diagnostics_indicator = function(_, _, diagnostics)
                local icons = require("utils.icons").diagnostics

                local symbols = {
                    error = icons.Error,
                    warning = icons.Warning,
                    hint = icons.Hint,
                    info = icons.Information,
                }

                local result = {}

                for name, count in pairs(diagnostics) do
                    if count > 0 then
                        table.insert(result, symbols[name] .. count)
                    end
                end

                return table.concat(result, " ")
            end,

            separator_style = "slant",

            show_buffer_close_icons = false,
            show_close_icon = false,

            color_icons = true,

            offsets = {
                {
                    filetype = "NvimTree",
                    text = "Explorer",
                    highlight = "Directory",
                    text_align = "left",
                },
            },
        },
    },
}
