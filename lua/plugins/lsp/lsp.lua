return {
    --------------------------------------------------------------------------
    -- Mason
    --------------------------------------------------------------------------
    {
        "williamboman/mason.nvim",
        lazy = false,
        opts = {},
    },

    --------------------------------------------------------------------------
    -- LSP
    --------------------------------------------------------------------------
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        -- cmd = { "LspInfo", "LspStart" },

        dependencies = {
            "williamboman/mason-lspconfig.nvim",
            "hrsh7th/cmp-nvim-lsp",
        },

        config = function()
            local icons = require("utils.icons")
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            ------------------------------------------------------------------
            -- Diagnostics
            ------------------------------------------------------------------

            vim.diagnostic.config({
                virtual_text = true,
                underline = true,
                severity_sort = true,
                update_in_insert = false,

                signs = {
                    text = {
                        [vim.diagnostic.severity.ERROR] = icons.diagnostics.Error,
                        [vim.diagnostic.severity.WARN] = icons.diagnostics.Warning,
                        [vim.diagnostic.severity.INFO] = icons.diagnostics.Information,
                        [vim.diagnostic.severity.HINT] = icons.diagnostics.Hint,
                    },
                },
            })

            ------------------------------------------------------------------
            -- LSP Keymaps
            ------------------------------------------------------------------

            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(event)
                    local map = function(lhs, rhs, desc)
                        vim.keymap.set("n", lhs, rhs, {
                            buffer = event.buf,
                            desc = desc,
                        })
                    end

                    map("gD", vim.lsp.buf.declaration, "Go to Declaration")
                    map("gd", vim.lsp.buf.definition, "Go to Definition")
                    map("gi", vim.lsp.buf.implementation, "Go to Implementation")
                    map("gr", vim.lsp.buf.references, "References")
                end,
            })

            ------------------------------------------------------------------
            -- Mason
            ------------------------------------------------------------------

            require("mason").setup()

            require("mason-lspconfig").setup({
                ensure_installed = {
                    "clangd",
                    "cmake",
                    "cssls",
                    "emmet_language_server",
                    "glsl_analyzer",
                    "glslls",
                    "html",
                    "lua_ls",
                    "neocmake",
                    "tailwindcss",
                    "ts_ls",
                },

                automatic_installation = true,
            })

            ------------------------------------------------------------------
            -- Helper
            ------------------------------------------------------------------

            local function setup(server, opts)
                opts = opts or {}
                opts.capabilities = capabilities

                vim.lsp.config(server, opts)
                vim.lsp.enable(server)
            end

            ------------------------------------------------------------------
            -- Servers
            ------------------------------------------------------------------

            setup("clangd", {
                filetypes = {
                    "c",
                    "cpp",
                    "objc",
                    "objcpp",
                    "cuda",
                },
                single_file_support = true,

                root_dir = function(bufnr, on_dir)
                    local root = vim.fs.root(bufnr, {
                        "compile_commands.json",
                        "CMakeLists.txt",
                        ".git",
                    })

                    if root then
                        on_dir(root)
                    end
                end,

            })

            setup("cmake")

            setup("neocmake")

            setup("cssls")

            setup("emmet_language_server")

            setup("glsl_analyzer")

            setup("glslls", {
                cmd = {
                    "glslls",
                    "--stdin",
                    "--target-env=opengl",
                },
            })

            setup("html")

            setup("tailwindcss")

            setup("ts_ls")

            setup("lua_ls", {
                settings = {
                    Lua = {
                        completion = {
                            callSnippet = "Replace",
                        },
                    },
                },
            })
        end,
    },

    --------------------------------------------------------------------------
    -- nvim-cmp
    --------------------------------------------------------------------------
    {
        "hrsh7th/nvim-cmp",
        version = false,
        event = { "InsertEnter", "CmdlineEnter" },

        dependencies = {
            "L3MON4D3/LuaSnip",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-path",
        },

        config = function()
            local cmp = require("cmp")

            cmp.setup({
                window = {
                    completion = cmp.config.window.bordered(),
                    documentation = cmp.config.window.bordered(),
                },

                formatting = {
                    fields = { "menu", "abbr", "kind" },

                    format = function(entry, item)
                        local menu_icon = {
                            nvim_lsp = "λ",
                            luasnip = "⋗",
                            buffer = "Ω",
                            path = "🖫",
                            nvim_lua = "Π",
                        }

                        item.menu = menu_icon[entry.source.name]
                        return item
                    end,
                },

                sources = {
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                    { name = "path" },
                    { name = "buffer" },
                },

                mapping = cmp.mapping.preset.insert({
                    ["<CR>"] = cmp.mapping.confirm({
                        select = false,
                    }),

                    ["<C-j>"] = cmp.mapping.select_next_item(),

                    ["<C-k>"] = cmp.mapping.select_prev_item(),

                    ["<C-Space>"] = cmp.mapping.complete(),

                    ["<C-u>"] = cmp.mapping.scroll_docs(-4),

                    ["<C-d>"] = cmp.mapping.scroll_docs(4),
                }),
            })
        end,
    },
}
