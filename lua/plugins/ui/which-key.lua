return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    init = function()
        vim.o.timeout = true
        vim.o.timeoutlen = 300
    end,

    config = function()
        local icon = require("utils.icons")
        local setup = {
            preset = "modern",
            sort = {"manual"},
            win = {
                title = false,
                wo = {
                    winblend = 10,
                },
            },
        }

        local wk = require("which-key")

        wk.add({

            { "<leader>;", "<cmd>Alpha<CR>", desc = "Home", nowait = true, remap = false, icon = {icon = icon.misc.CircuitBoard, color = "azure"}},
            { "<leader>w", "<cmd>wa!<CR>", desc = "Save", nowait = true, remap = false, icon = {icon = icon.misc.Smiley, color = "red" }},
            { "<leader>q", "<cmd>q!<CR>", desc = "Quit", nowait = true, remap = false, icon = {icon = icon.ui.SignOut, color = "red" }},
            { "<leader>c", "<cmd>bp<bar>sp<bar>bn<bar>bd<CR>", desc = "Close Buffer", nowait = true, remap = false, icon = {icon = icon.ui.Close, color = "red"}},
            { "<leader>h", "<cmd>nohlsearch<CR>", desc = "No Highlight", nowait = true, remap = false, icon = icon.misc.Squirrel },
            { "<leader>/", "<Plug>(comment_toggle_linewise_current)", desc = "Comment", icon = "//"},
            { "<leader>/", "<Plug>(comment_toggle_linewise_visual)", desc = "Comment", mode = "v", icon = "//" },
            { "<leader>e", "<cmd>NvimTreeToggle<CR>", desc = "Explorer", nowait = true, remap = false, icon = {icon = icon.ui.Text, color = "green" }},

            -- Telescope
            { "<leader>f", group = "Find", nowait = true, remap = false, icon = {icon = icon.ui.Telescope, color = "green" }},
            { "<leader>fC", "<cmd>Telescope colorscheme<cr>", desc = "Colorscheme", nowait = true, remap = false },
            { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files", nowait = true, remap = false },
            { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help", nowait = true, remap = false },
            { "<leader>fl", "<cmd>Telescope resume<cr>", desc = "Last Search", nowait = true, remap = false },
            { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent File", nowait = true, remap = false },
            { "<leader>fp", "<cmd>Oil<cr>", desc = "Open Directory", nowait = true, remap = false },
            { "<leader>ft", "<cmd>Telescope live_grep<cr>", desc = "Find Text", nowait = true, remap = false },
            { "<leader>fc", "<cmd>Telescope current_buffer_fuzzy_find<cr>", desc = "Find Text in File", nowait = true, remap = false },
            { "<leader>fR", "<cmd>Telescope lsp_references<cr>", desc = "Find References", nowait = true, remap = false },
            { "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Find Symbol", nowait = true, remap = false },
            { "<leader>fw", "<cmd>Telescope lsp_dynamic_workspace_symbols<cr>", desc = "Find Workspace Symbols", nowait = true, remap = false },

            -- LSP
            { "<leader>l", group = "LSP", nowait = true, remap = false, icon = {icon = icon.kind.Event, color = "purple" }},
            { "<leader>la", "<cmd>lua vim.lsp.buf.code_action()<cr>", desc = "Code Action", nowait = true, remap = false },
            { "<leader>lf", "<cmd>lua vim.lsp.buf.format({async = true, filter = function(client) return client.name ~= 'typescript-tools' end})<cr>", desc = "Format", nowait = true, remap = false },
            { "<leader>lh", "<cmd>lua vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())<CR>", desc = "Hints", nowait = true, remap = false },
            { "<leader>li", "<cmd>LspInfo<cr>", desc = "Info", nowait = true, remap = false },
            { "<leader>lj", "<cmd>lua vim.diagnostic.goto_next()<cr>", desc = "Next Diagnostic", nowait = true, remap = false },
            { "<leader>lk", "<cmd>lua vim.diagnostic.goto_prev()<cr>", desc = "Prev Diagnostic", nowait = true, remap = false },
            { "<leader>ll", "<cmd>lua vim.lsp.codelens.run()<cr>", desc = "CodeLens Action", nowait = true, remap = false },
            { "<leader>lq", "<cmd>lua vim.diagnostic.setloclist()<cr>", desc = "Quickfix", nowait = true, remap = false },
            { "<leader>lr", "<cmd>lua vim.lsp.buf.rename()<cr>", desc = "Rename", nowait = true, remap = false },

            -- Lazy git
            { "<leader>g", group = "LazyGit", nowait = true, remap = false, icon = {icon = icon.git.Branch, color = "purple" }},
            { "<leader>gg", ":LazyGit<CR>", desc = "LazyGit", nowait = true, remap = false },

            -- Cmake tools
            { "<leader>m", group = "CMake", nowait = true, remap = false, icon = {icon = icon.ui.Code, color = "purple" }},
            { "<leader>mb", ":CMakeBuild<CR>", desc = "Build", nowait = true, remap = false },
            { "<leader>mc", ":CMakeClean<CR>", desc = "Clean", nowait = true, remap = false },
            { "<leader>md", ":CMakeDebug<CR>", desc = "Debug", nowait = true, remap = false },
            { "<leader>ml", ":CMakeLaunchArgs ", desc = "LaunchArgs", nowait = true, remap = false },
            { "<leader>mr", ":CMakeRun<CR>", desc = "Run", nowait = true, remap = false },
            { "<leader>ms", ":CMakeSettings<CR>", desc = "Settings", nowait = true, remap = false },
            { "<leader>mw", ":CMakeSelectCwd<CR>", desc = "Select Cwd", nowait = true, remap = false },
            { "<leader>mt", ":CMakeRunTest<CR>", desc = "RunTest", nowait = true, remap = false },

            -- Ouroboros
            { "<leader>i", group = "Ouroboros", nowait = true, remap = false, icon = {icon = icon.kind.Enum, color = "purple" }},
            { "<leader>ii", "<cmd>Ouroboros<CR>", desc = "Switch", nowait = true, remap = false },
            { "<leader>iv", "<cmd>vsplit | Ouroboros<CR>", desc = "Switch in vsplit", nowait = true, remap = false },
            { "<leader>ix", "<cmd>split | Ouroboros<CR>", desc = "Switch in split", nowait = true, remap = false },
            { "<leader>id", ":TSCppDefineClassFunc<CR>", desc = "Define class function", mode = "v", nowait = true, remap = false },
            { "<leader>ic", ":TSCppMakeConcreteClass<CR>", desc = "Create concrete class", mode = "v", nowait = true, remap = false },
            { "<leader>i3", ":TSCppRuleOf3<CR>", desc = "Add rule of 3", mode = "v", nowait = true, remap = false },
            { "<leader>i5", ":TSCppRuleOf5<CR>", desc = "Add rule of 5", mode = "v", nowait = true, remap = false },

            -- OpenCode
            { "<leader>a", group = "Ai", nowait = true, remap = false },
            { "<leader>at", function() vim.cmd("botright vsplit") vim.cmd("terminal opencode") vim.cmd("startinsert") end, desc = "Open Opencode TUI", nowait = true, remap = false },

            { "<leader>aa", function() require("opencode").ask("@this: ") end, desc = "Ask Opencode", mode = { "n", "x" }, nowait = true, remap = false },
            { "<leader>as", function() require("opencode").select() end, desc = "Select Opencode", mode = { "n", "x" }, nowait = true, remap = false },
            { "go", function() return require("opencode").operator("@this ") end, desc = "Append range to Opencode", mode = { "n", "x" }, expr = true, nowait = true, remap = false },
            { "goo", function() return require("opencode").operator("@this ") .. "_" end, desc = "Append line to Opencode", mode = "n", expr = true, nowait = true, remap = false },

            -- Debug
            { "<leader>d", group = "Debug", nowait = true, remap = false },
            { "<leader>da", function() require("dap").continue({ before = function() return vim.fn.input("Args: ") end }) end, desc = "Run with Args", nowait = true, remap = false },
            { "<leader>dU", function() require("dapui").toggle({}) end, desc = "Dap UI", nowait = true, remap = false, icon = {icon = icon.diagnostics.Debug, color = "purple"}},
            { "<leader>de", function() require("dapui").eval() end, desc = "Eval", mode = { "n", "v" }, nowait = true, remap = false },
            { "<leader>dT", function() require("dap").set_breakpoint(vim.fn.input('Breakpoint condition: ')) end, desc = "Breakpoint Condition", nowait = true, remap = false },
            { "<leader>dt", function() require("dap").toggle_breakpoint() end, desc = "Toggle Breakpoint", nowait = true, remap = false },
            { "<leader>dc", function() require("dap").continue() end, desc = "Continue", nowait = true, remap = false },
            { "<leader>dC", function() require("dap").run_to_cursor() end, desc = "Run to Cursor", nowait = true, remap = false },
            { "<leader>dg", function() require("dap").goto_() end, desc = "Go to line (no execute)", nowait = true, remap = false },
            { "<leader>di", function() require("dap").step_into() end, desc = "Step Into", nowait = true, remap = false },
            { "<leader>dj", function() require("dap").down() end, desc = "Down", nowait = true, remap = false },
            { "<leader>dk", function() require("dap").up() end, desc = "Up", nowait = true, remap = false },
            { "<leader>dl", function() require("dap").run_last() end, desc = "Run Last", nowait = true, remap = false },
            { "<leader>do", function() require("dap").step_out() end, desc = "Step Out", nowait = true, remap = false },
            { "<leader>du", function() require("dap").step_over() end, desc = "Step Over", nowait = true, remap = false },
            { "<leader>dp", function() require("dap").pause() end, desc = "Pause", nowait = true, remap = false },
            { "<leader>dr", function() require("dap").repl.toggle() end, desc = "Toggle REPL", nowait = true, remap = false },
            { "<leader>ds", function() require("dap").session() end, desc = "Session", nowait = true, remap = false },
            { "<leader>dd", function() require("dap").terminate() end, desc = "Terminate", nowait = true, remap = false },
            { "<leader>dw", function() require("dap.ui.widgets").hover() end, desc = "Widgets", nowait = true, remap = false },

            -- Obsidian
            { "<leader>o", group = "Obsidian", nowait = true, remap = false, icon = icon.ui.Pencil },
            { "<leader>of", "<cmd>ObsidianSearch<CR>", desc = "Search", nowait = true, remap = false },
            { "<leader>on", ":ObsidianNew ", desc = "New", nowait = true, remap = false },
            { "<leader>oo", "<cmd>ObsidianOpen<CR>", desc = "Open", nowait = true, remap = false },
            { "<leader>oq", "<cmd>ObsidianQuickSwitch<CR>", desc = "QuickSwitch", nowait = true, remap = false },
            { "<leader>or", ":ObsidianRename ", desc = "Rename", nowait = true, remap = false },

            -- Zen mode
            { "<leader>z", group = "ZenMode", nowait = true, remap = false, icon = icon.ui.Target },
            { "<leader>zz", ":ZenMode<CR>", desc = "ZenMode", nowait = true, remap = false },

            -- Spellwarn
            { "<leader>s", group = "Spellwarn", nowait = true, remap = false, icon = icon.ui.Pencil },
            { "<leader>st", ":set invspell<CR>", desc = "Toggle spell", nowait = true, remap = false },
            { "<leader>sw", ":Spellwarn toggle<CR>", desc = "Spellwarn toggle", nowait = true, remap = false },

            -- Live preview
            { "<leader>p", group = "Live preview", nowait = true, remap = false, icon = {icon = icon.ui.Target, color = "purple" }},
            { "<leader>pp", ":LivePreview start<CR>", desc = "Start", nowait = true, remap = false },
            { "<leader>px", ":LivePreview close<CR>", desc = "Close", nowait = true, remap = false },

        })

        require("which-key").setup(setup)




    end
}
