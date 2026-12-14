vim.pack.add({
    'https://github.com/nvim-treesitter/nvim-treesitter',
    'https://github.com/nvim-treesitter/nvim-treesitter-context',
})

require('nvim-treesitter').setup()

vim.api.nvim_create_autocmd('FileType', {
    pattern = Pattern,
    callback = function(ev)
        require("nvim-treesitter").install({ ev.match })
        vim.treesitter.start()
    end,
})
