vim.pack.add({
    { src = 'https://github.com/nvim-mini/mini.icons', version = 'stable' },
    { src = 'https://github.com/nvim-mini/mini.diff',  version = 'stable' },
})

require('mini.icons').setup()
require('mini.diff').setup({
    view = {
        style = 'sign',
        signs = { add = '|', change = '|', delete = '_' }
    }
})
