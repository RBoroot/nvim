return {
    {
        "Civitasv/cmake-tools.nvim",
        lazy = true,
        init = function()
            local loaded = false

            local function check()
                local cwd = vim.uv.cwd()

                if vim.fn.filereadable(cwd .. "/CMakeLists.txt") == 1 then
                    require("lazy").load({
                        plugins = {
                            "cmake-tools.nvim",
                        },
                    })

                    loaded = true
                end
            end

            check()

            vim.api.nvim_create_autocmd("DirChanged", {
                callback = function()
                    if not loaded then
                        check()
                    end
                end,
            })
        end,

        opts = {
            cmake_regenerate_on_save = false,

            cmake_executor = {
                name = "toggleterm",
                singleton = true,
            },

            cmake_runner = {
                name = "toggleterm",
                singleton = true,
            },

            cmake_notifications = {
                runner = {
                    enabled = false,
                },

                executor = {
                    enabled = false,
                },
            },

            cmake_virtual_text_support = false,
        },
    },
}
