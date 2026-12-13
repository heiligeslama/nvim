vim.pack.add({
    { src = 'https://github.com/nvim-mini/mini.diff',  version = 'stable' },
    { src = 'https://github.com/nvim-mini/mini.icons', version = 'stable' },
})

require('mini.diff').setup({
    view = {
        style = 'sign',
        signs = { add = '|', change = '|', delete = '_' }
    }
})
require('mini.icons').setup()
