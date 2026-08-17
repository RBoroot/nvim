return {
    "nvim-lualine/lualine.nvim",

    event = "VeryLazy",

    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },

    opts = {
        options = {
            theme = "auto",

            globalstatus = true,

            component_separators = {
                left = "",
                right = "",
            },

            section_separators = {
                left = "",
                right = "",
            },

            disabled_filetypes = {
                statusline = {
                    "NvimTree",
                    "Oil",
                    "TelescopePrompt",
                    "alpha",
                },
            },
        },

        sections = {

            ------------------------------------------------------------------
            -- LEFT SIDE
            ------------------------------------------------------------------

            lualine_a = {
                {
                    "mode",
                    fmt = function(str)
                        return str:sub(1,1)
                    end,
                },
            },


            lualine_b = {

                {
                    "branch",
                    icon = "",
                },

                {
                    "diff",
                    symbols = {
                        added = " ",
                        modified = " ",
                        removed = " ",
                    },
                },
            },


            lualine_c = {

                {
                    "filename",
                    path = 3,
                    symbols = {
                        modified = " ●",
                        readonly = " ",
                        unnamed = " [No Name]",
                    },
                },

            },


            ------------------------------------------------------------------
            -- RIGHT SIDE
            ------------------------------------------------------------------

            lualine_x = {

                {
                    "diagnostics",
                    symbols = {
                        error = " ",
                        warn = " ",
                        info = " ",
                        hint = "󰌵 ",
                    },
                },


                {
                    function()

                        local clients = vim.lsp.get_clients({
                            bufnr = 0,
                        })

                        if #clients == 0 then
                            return "󰒙"
                        end

                        local names = {}

                        for _, client in ipairs(clients) do
                            table.insert(names, client.name)
                        end

                        return "󰒋 " .. table.concat(names, ",")

                    end,

                },


                {
                    function()

                        if vim.bo.fileencoding == "" then
                            return ""
                        end

                        return vim.bo.fileencoding

                    end,

                },


                "fileformat",

                "filetype",

            },


            lualine_y = {

                {
                    "searchcount",
                },

                "progress",

            },


            lualine_z = {

                {
                    "location",
                },

            },
        },
    },
}

-- minimal
-- return {
--     "nvim-lualine/lualine.nvim",
--
--     event = "VeryLazy",
--
--     dependencies = {
--         "nvim-tree/nvim-web-devicons",
--     },
--
--     opts = {
--         options = {
--             theme = "auto",
--
--             globalstatus = true,
--
--             component_separators = {
--                 left = "",
--                 right = "",
--             },
--
--             section_separators = {
--                 left = "",
--                 right = "",
--             },
--
--             disabled_filetypes = {
--                 statusline = {
--                     "NvimTree",
--                     "Oil",
--                     "TelescopePrompt",
--                 },
--             },
--         },
--
--         sections = {
--             lualine_a = {
--                 "mode",
--             },
--
--             lualine_b = {
--                 "branch",
--             },
--
--             lualine_c = {
--                 {
--                     "filename",
--                     path = 1,
--                 },
--             },
--
--             lualine_x = {
--                 {
--                     "diagnostics",
--                     symbols = {
--                         error = " ",
--                         warn = " ",
--                         info = " ",
--                         hint = "󰌵 ",
--                     },
--                 },
--
--                 "filetype",
--             },
--
--             lualine_y = {
--                 "progress",
--             },
--
--             lualine_z = {
--                 "location",
--             },
--         },
--     },
-- }
