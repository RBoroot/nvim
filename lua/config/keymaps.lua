local keymap = vim.keymap.set

--------------------------------------------------------------------------------
-- Window Navigation
--------------------------------------------------------------------------------

keymap("n", "<C-h>", "<C-w><C-h>", { desc = "Focus left window" })
keymap("n", "<C-j>", "<C-w><C-j>", { desc = "Focus lower window" })
keymap("n", "<C-k>", "<C-w><C-k>", { desc = "Focus upper window" })
keymap("n", "<C-l>", "<C-w><C-l>", { desc = "Focus right window" })

--------------------------------------------------------------------------------
-- Insert & Command Mode
--------------------------------------------------------------------------------

keymap("i", "jk", "<Esc>", { desc = "Exit insert mode" })
keymap("i", "kj", "<Esc>", { desc = "Exit insert mode" })

keymap("c", "jk", "<Esc>", { desc = "Exit command mode" })
keymap("c", "kj", "<Esc>", { desc = "Exit command mode" })

--------------------------------------------------------------------------------
-- Visual Mode
--------------------------------------------------------------------------------

keymap("v", "<", "<gv", { desc = "Indent left" })
keymap("v", ">", ">gv", { desc = "Indent right" })

-- Keep pasted text in register
keymap("x", "p", [["_dP]], { desc = "Paste without overwriting register" })

--------------------------------------------------------------------------------
-- Move Lines
--------------------------------------------------------------------------------

keymap("n", "<A-j>", "<cmd>m .+1<CR>==", { desc = "Move line down" })
keymap("n", "<A-k>", "<cmd>m .-2<CR>==", { desc = "Move line up" })

keymap("i", "<A-j>", "<Esc><cmd>m .+1<CR>==gi", { desc = "Move line down" })
keymap("i", "<A-k>", "<Esc><cmd>m .-2<CR>==gi", { desc = "Move line up" })

keymap("v", "<A-j>", ":m '>+1<CR>gv=gv", {
    desc = "Move selection down",
    silent = true,
})

keymap("v", "<A-k>", ":m '<-2<CR>gv=gv", {
    desc = "Move selection up",
    silent = true,
})

--------------------------------------------------------------------------------
-- Window Resize
--------------------------------------------------------------------------------

keymap("n", "<C-Up>", "<cmd>resize +2<CR>", { desc = "Increase window height" })
keymap("n", "<C-Down>", "<cmd>resize -2<CR>", { desc = "Decrease window height" })

keymap("n", "<C-Left>", "<cmd>vertical resize -2<CR>", {
    desc = "Decrease window width",
})

keymap("n", "<C-Right>", "<cmd>vertical resize +2<CR>", {
    desc = "Increase window width",
})

--------------------------------------------------------------------------------
-- Buffers
--------------------------------------------------------------------------------

keymap("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
keymap("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Next buffer" })

--------------------------------------------------------------------------------
-- Compiler
--------------------------------------------------------------------------------

keymap("n", "<S-F6>", function()
    vim.cmd("CompilerStop")
    vim.cmd("CompilerRedo")
end, {
    desc = "Redo last compilation",
})

--------------------------------------------------------------------------------
-- Clipboard
--------------------------------------------------------------------------------

keymap({ "n", "v" }, "<D-v>", '"+p', { desc = "Paste from clipboard" })
keymap("i", "<D-v>", "<C-r>+", { desc = "Paste from clipboard" })
keymap("c", "<D-v>", "<C-r>+", { desc = "Paste from clipboard" })
keymap("t", "<D-v>", "<C-r>+", { desc = "Paste from clipboard" })

--------------------------------------------------------------------------------
-- Oil.nvim
--------------------------------------------------------------------------------

keymap("n", "-", "<CMD>Oil --float<CR>", {
    desc = "Open parent directory",
})

--------------------------------------------------------------------------------
-- Neovide
--------------------------------------------------------------------------------

if vim.g.neovide then
    local function change_scale(delta)
        vim.g.neovide_scale_factor =
            math.max(0.1, math.min(2.0, vim.g.neovide_scale_factor + delta))
    end

    local function change_opacity(delta)
        vim.g.neovide_opacity =
            math.max(0.0, math.min(1.0, vim.g.neovide_opacity + delta))
    end

    keymap("n", "<C-+>", function()
        change_scale(0.1)
    end, { desc = "Increase UI scale" })

    keymap("n", "<C-->", function()
        change_scale(-0.1)
    end, { desc = "Decrease UI scale" })

    keymap("n", "<C-0>", function()
        vim.g.neovide_scale_factor = 1.0
    end, { desc = "Reset UI scale" })

    keymap("n", "<C-(>", function()
        change_opacity(0.05)
    end, { desc = "Increase opacity" })

    keymap("n", "<C-)>", function()
        change_opacity(-0.05)
    end, { desc = "Decrease opacity" })

    keymap("n", "<C-9>", function()
        vim.g.neovide_opacity = 0.8
    end, { desc = "Reset opacity" })

    keymap("v", "<C-S-c>", '"+y', { desc = "Copy" })
    keymap("n", "<C-S-v>", '"+P', { desc = "Paste" })
    keymap("v", "<C-v>", '"+P', { desc = "Paste" })
    keymap("c", "<C-v>", "<C-R>+", { desc = "Paste" })
    keymap("i", "<C-v>", '<Esc>"+Pli', { desc = "Paste" })
end
