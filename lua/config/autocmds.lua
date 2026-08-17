local autocmd = vim.api.nvim_create_autocmd

--------------------------------------------------------------------------------
-- Highlight on Yank
--------------------------------------------------------------------------------

autocmd("TextYankPost", {
    callback = function()
        vim.highlight.on_yank({
            higroup = "Visual",
            timeout = 60,
        })
    end,
})

--------------------------------------------------------------------------------
-- Close Temporary Windows with q
--------------------------------------------------------------------------------

autocmd("FileType", {
    pattern = {
        "netrw",
        "Jaq",
        "qf",
        "git",
        "help",
        "man",
        "lspinfo",
        "oil",
        "spectre_panel",
        "lir",
        "DressingSelect",
        "tsplayground",
    },

    callback = function(event)
        vim.bo[event.buf].buflisted = false

        vim.keymap.set("n", "q", "<cmd>close<CR>", {
            buffer = event.buf,
            silent = true,
            desc = "Close window",
        })
    end,
})

--------------------------------------------------------------------------------
-- Restore Cursor Position
--------------------------------------------------------------------------------

autocmd("BufReadPost", {
    callback = function(event)
        local ignore = {
            gitcommit = true,
        }

        if ignore[vim.bo[event.buf].filetype] then
            return
        end

        local mark = vim.api.nvim_buf_get_mark(event.buf, '"')
        local line_count = vim.api.nvim_buf_line_count(event.buf)

        if mark[1] > 0 and mark[1] <= line_count then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
        end
    end,
})

--------------------------------------------------------------------------------
-- Reload Files Changed Outside of Neovim
--------------------------------------------------------------------------------

autocmd({ "FocusGained", "TermClose", "TermLeave", "BufEnter" }, {
    callback = function()
        if vim.fn.mode() ~= "c" then
            vim.cmd.checktime()
        end
    end,
})

--------------------------------------------------------------------------------
-- Disable Command Window
--------------------------------------------------------------------------------

autocmd("CmdWinEnter", {
    callback = function()
        vim.cmd.quit()
    end,
})
