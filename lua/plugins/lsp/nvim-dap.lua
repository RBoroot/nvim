-- return {
--     {
--         "mfussenegger/nvim-dap",
--         opt = true,
--         event = "BufReadPre",
--         module = { "dap" },
--
--         dependencies = {
--
--             {
--                 "rcarriga/nvim-dap-ui",
--                 dependencies = {
--                     "nvim-neotest/nvim-nio",
--                 },
--                 opts = {
--                     floating = { border = "rounded" }
--                 },
--                 config = function(_, opts)
--                     local dap = require("dap")
--                     local dapui = require("dapui")
--                     dap.listeners.after.event_initialized["dapui_config"] = function()
--                         dapui.open({})
--                     end
--                     dap.listeners.before.event_terminated["dapui_config"] = function()
--                         dapui.close({})
--                     end
--                     dap.listeners.before.event_exited["dapui_config"] = function()
--                         dapui.close({})
--                     end
--                     dapui.setup(opts)
--                 end,
--             },
--             {
--                 "rcarriga/cmp-dap",
--                 dependencies = { "nvim-cmp" },
--                 config = function()
--                     require("cmp").setup.filetype(
--                         { "dap-repl", "dapui_watches", "dapui_hover" },
--                         {
--                             sources = {
--                                 { name = "dap" },
--                             },
--                         }
--                     )
--                 end,
--             },
--
--             -- virtual text for the debugger
--             {
--                 "theHamsta/nvim-dap-virtual-text",
--                 opts = {},
--             },
--             {
--                 "nvim-telescope/telescope-dap.nvim",
--             },
--
--             -- mason.nvim integration
--             {
--                 "jay-babu/mason-nvim-dap.nvim",
--                 dependencies = "mason.nvim",
--                 cmd = { "DapInstall", "DapUninstall" },
--                 opts = {
--                     -- Makes a best effort to setup the various debuggers with
--                     -- reasonable debug configurations
--                     automatic_installation = true,
--
--                     -- You can provide additional configuration to the handlers,
--                     -- see mason-nvim-dap README for more information
--                     handlers = {},
--
--                     -- You'll need to check that you have the required things installed
--                     -- online, please don't ask me how to install them :)
--                     ensure_installed = {
--                         "codelldb",
--                         "cpptools",
--                         -- Update this to ensure that you have the debuggers for the langs you want
--                     },
--                 },
--             },
--         },
--
--         config = function()
--             local dap = require("dap")
--             local dap_virtual_text_status = require("nvim-dap-virtual-text")
--
--             dap_virtual_text_status.setup({
--                 enabled = true,                -- enable this plugin (the default)
--                 enabled_commands = true,       -- create commands DapVirtualTextEnable, DapVirtualTextDisable, DapVirtualTextToggle, (DapVirtualTextForceRefresh for refreshing when debug adapter did not notify its termination)
--                 highlight_changed_variables = true, -- highlight changed values with NvimDapVirtualTextChanged, else always NvimDapVirtualText
--                 highlight_new_as_changed = false, -- highlight new variables in the same way as changed variables (if highlight_changed_variables)
--                 show_stop_reason = true,       -- show stop reason when stopped for exceptions
--                 commented = true,              -- prefix virtual text with comment string
--                 only_first_definition = true,  -- only show virtual text at first definition (if there are multiple)
--                 all_references = false,        -- show virtual text on all all references of the variable (not only definitions)
--                 filter_references_pattern = "<module", -- filter references (not definitions) pattern when all_references is activated (Lua gmatch pattern, default filters out Python modules)
--                 -- experimental features:
--                 virt_text_pos = "eol",         -- position of virtual text, see `:h nvim_buf_set_extmark()`
--                 all_frames = false,            -- show virtual text for all stack frames not only current. Only works for debugpy on my machine.
--                 virt_lines = false,            -- show virtual lines instead of virtual text (will flicker!)
--                 virt_text_win_col = nil        -- position the virtual text at a fixed window column (starting from the first text column) ,
--                 -- e.g. 80 to position at column 80, see `:h nvim_buf_set_extmark()`
--             })
--
--             local icons = require("utils.icons")
--             vim.api.nvim_set_hl(0, "DapStoppedLinehl", { bg = "#555530" })
--             vim.fn.sign_define("DapBreakpoint",
--                 { text = icons.diagnostics.Debug, texthl = "DapBreakpoint", linehl = "", numhl = "" })
--             vim.fn.sign_define("DapBreakpointCondition",
--                 { text = icons.misc.CircuitBoard, texthl = "DapBreakpointCondition", linehl = "", numhl = "" })
--             vim.fn.sign_define("DapLogPoint",
--                 { text = icons.misc.Package, texthl = "DapLogPoint", linehl = "", numhl = "" })
--             vim.fn.sign_define("DapStopped",
--                 { text = icons.ui.Triangle, texthl = "Error", linehl = "DapStoppedLinehl", numhl = "" })
--             vim.fn.sign_define("DapBreakpointRejected",
--                 { text = icons.diagnostics.Error, texthl = "Error", linehl = "", numhl = "" })
--
--             -- cpp
--
--             dap.configurations.c = {
--                 {
--                     name = "C++ Debug And Run",
--                     type = "codelldb",
--                     request = "launch",
--                     program = function()
--                         return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
--                     end,
--                     cwd = "${workspaceFolder}",
--                     stopOnEntry = false,
--                     runInTerminal = true,
--                     console = "integratedTerminal",
--                 },
--             }
--             dap.adapters.codelldb = {
--                 type = "server",
--                 port = "${port}",
--                 executable = {
--                     command = vim.fn.stdpath('data') .. '/mason/bin/codelldb',
--                     args = { "--port", "${port}" },
--                 }
--             }
--             dap.configurations.cpp = dap.configurations.c
--         end
--     }
--
-- }
return {
    {
        "mfussenegger/nvim-dap",
        event = "BufReadPre",

        dependencies = {
            {
                "rcarriga/nvim-dap-ui",
                dependencies = {
                    "nvim-neotest/nvim-nio",
                },

                opts = {
                    floating = {
                        border = "rounded",
                    },
                },

                config = function(_, opts)
                    local dap = require("dap")

                    dap.set_log_level("TRACE")
                    local dapui = require("dapui")

                    dap.listeners.after.event_initialized["dapui_config"] = function()
                        dapui.open()
                    end

                    dap.listeners.before.event_terminated["dapui_config"] = function()
                        dapui.close()
                    end

                    dap.listeners.before.event_exited["dapui_config"] = function()
                        dapui.close()
                    end

                    dapui.setup(opts)
                end,
            },

            {
                "rcarriga/cmp-dap",

                dependencies = {
                    "hrsh7th/nvim-cmp",
                },

                config = function()
                    require("cmp").setup.filetype(
                        {
                            "dap-repl",
                            "dapui_watches",
                            "dapui_hover",
                        },
                        {
                            sources = {
                                {
                                    name = "dap",
                                },
                            },
                        }
                    )
                end,
            },

            {
                "theHamsta/nvim-dap-virtual-text",

                opts = {
                    enabled = true,
                    highlight_changed_variables = true,
                    show_stop_reason = true,
                    commented = true,
                    virt_text_pos = "eol",
                },
            },

            {
                "nvim-telescope/telescope-dap.nvim",
            },

            {
                "jay-babu/mason-nvim-dap.nvim",

                dependencies = {
                    "williamboman/mason.nvim",
                },

                opts = {
                    automatic_installation = true,

                    ensure_installed = {
                        "codelldb",
                    },
                },
            },
        },

        config = function()
            local dap = require("dap")
            local icons = require("utils.icons")

            --------------------------------------------------
            -- DAP Signs
            --------------------------------------------------

            vim.fn.sign_define(
                "DapBreakpoint",
                {
                    text = icons.diagnostics.Debug,
                    texthl = "DapBreakpoint",
                }
            )

            vim.fn.sign_define(
                "DapBreakpointCondition",
                {
                    text = icons.misc.CircuitBoard,
                    texthl = "DapBreakpointCondition",
                }
            )

            vim.fn.sign_define(
                "DapLogPoint",
                {
                    text = icons.misc.Package,
                    texthl = "DapLogPoint",
                }
            )

            vim.fn.sign_define(
                "DapStopped",
                {
                    text = icons.ui.Triangle,
                    texthl = "Error",
                }
            )

            vim.fn.sign_define(
                "DapBreakpointRejected",
                {
                    text = icons.diagnostics.Error,
                    texthl = "Error",
                }
            )


            --------------------------------------------------
            -- CodeLLDB adapter
            --------------------------------------------------

            dap.adapters.codelldb = {
                type = "server",

                port = "${port}",

                executable = {
                    command = vim.fn.exepath("codelldb"),

                    args = {
                        "--port",
                        "${port}",
                    },
                },
            }

            --------------------------------------------------
            -- CMake Tools integration
            --------------------------------------------------

            local cmake = require("cmake-tools")

            dap.configurations.cpp = {
                {
                    name = "CMake Debug",

                    type = "codelldb",

                    request = "launch",

                    program = function()
                        return cmake.get_launch_target_path()
                    end,

                    cwd = "${workspaceFolder}",

                    stopOnEntry = false,
                    console = "integratedTerminal"
                },
            }

            dap.configurations.c = dap.configurations.cpp
        end,
    },
}
