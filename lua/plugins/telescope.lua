return {
    'nvim-telescope/telescope.nvim', version = '*',
    opts = {
        pickers = {
            find_files = { hidden = true, no_ignore = true, },
            live_grep = { additional_args = { '--no-ignore', '--hidden' } },
        },
    },
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    }
}
