vim.pack.add({
  { src = 'https://github.com/nvim-mini/mini.statusline', version = 'stable' },
  { src = 'https://github.com/nvim-mini/mini.align', version = 'stable' },
})

require('mini.statusline').setup()
require('mini.align').setup()
