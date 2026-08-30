return {
    'jakemason/ouroboros',
    dependencies = { { 'nvim-lua/plenary.nvim' } },
    config = function()
        require('ouroboros').setup({
            extension_preferences_table = {
                -- Higher is better
                c = { h = 1, hpp = 2 },
                h = { c = 1, cpp = 2 },
                cpp = { hpp = 1, h = 2 },
                hpp = { c = 1, cpp = 2 },
            },
            -- if this is true and the matching file is already open in a pane, we'll
            -- switch to that pane instead of opening it in the current buffer
            switch_to_open_pane_if_possible = true,
        })
    end
}
