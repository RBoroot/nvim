local opt = vim.opt

-- UI
opt.number = true -- absolute line numbers
opt.relativenumber = false
opt.cursorline = true
opt.signcolumn = "yes"
opt.laststatus = 3
opt.numberwidth = 2 -- set number column width to 2 {default 4}
opt.showtabline = 1
opt.termguicolors = true
opt.wrap = false
opt.scrolloff = 16
opt.sidescrolloff = 8
opt.cmdheight = 0
opt.fillchars = {
    eob = " ",
    stl = " ",
    foldopen = "▾",
    foldclose = "▸",
    fold = " ",
    foldinner = " ", -- hide numeric fold-nesting levels when the foldcolumn is too narrow
}

-- Search
opt.hlsearch = true -- highlight all matches on previous search pattern
opt.smartcase = true -- smart case
opt.ignorecase = true

-- Splits
opt.splitbelow = true
opt.splitright = true
opt.splitkeep = "screen"

-- Indentation
opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.smartindent = true -- make indenting smarter again
opt.shiftround = true

-- Files
vim.o.fileencoding = "utf-8" -- the encoding written to a file
opt.confirm = true -- Confirm to save changes before exiting modified buffer
opt.swapfile = false -- creates a swapfile
opt.backup = false
opt.writebackup = false -- if a file is being edited by another program (or was written to file while editing with another program), it is not allowed to be edited
opt.undofile = true
opt.undolevels = 10000

-- Completion
opt.completeopt = { "menu", "menuone", "noselect" } -- mostly just for cmp
opt.pumheight = 10 -- pop up menu height
opt.pumblend = 10
opt.wildmode = "longest:full,full" -- better command-line completion

-- Editiong
opt.clipboard = "unnamedplus"
opt.virtualedit = "block"
opt.conceallevel = 2 -- so that `` is visible in markdown files
opt.inccommand = "split"
opt.whichwrap:append("<,>,[,],h,l")
opt.iskeyword:append("-")

-- Performance
opt.updatetime = 200
opt.timeoutlen = 300 -- time to wait for a mapped sequence to complete (in milliseconds)

-- Misc
opt.showcmd = false
opt.ruler = false
opt.spell = false
opt.spelllang = { "en" }

-- Disable netrw (for nvim-tree)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.nvim_tree_respect_buf_cwd = 1

-- Filetypes
vim.filetype.add({
    extension = {
        cpp = "cpp",
        cc = "cpp",
        cxx = "cpp",
        hpp = "cpp",
        hxx = "cpp",
        h = "cpp",
    },
})

-- Neovide
if vim.g.neovide then
    vim.o.guifont = "JetBrainsMono Nerd Font:h11"

    vim.g.neovide_padding_top = 25
    vim.g.neovide_padding_bottom = 0
    vim.g.neovide_padding_right = 5
    vim.g.neovide_padding_left = 5

    vim.g.neovide_hide_mouse_when_typing = true
    vim.g.neovide_opacity = 0.8
    vim.g.transparency = 0.0
    vim.g.neovide_cursor_animation_length = 0.03
    vim.g.neovide_cursor_trail_size = 0.1
    vim.g.neovide_cursor_animate_in_insert_mode = false
end
