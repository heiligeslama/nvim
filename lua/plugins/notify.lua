vim.pack.add({
    { src = 'https://github.com/nvim-mini/mini.notify', version = 'stable' },
    { src = 'https://github.com/nvim-mini/mini.pick',   version = 'stable' },
    { src = 'https://github.com/nvim-mini/mini.extra',  version = 'stable' },
})

require('mini.notify').setup({
    lsp_progress = {
        duration_last = 50,
    }
})

local mini = require('mini.pick')
local extra = require('mini.extra')

extra.setup()
mini.setup()

local function map(ctrl, callback, desc)
    vim.keymap.set('n', ctrl, callback, {
        desc = desc,
        silent = true,
        remap = true
    })
end

map('<C-p>', mini.builtin.files, 'Smart Find Files')
map('<C-b>,', mini.builtin.buffers, 'Buffers')
map('<C-g>', mini.builtin.grep_live, 'Grep')
map('<C-t>', extra.pickers.git_branches, 'Git Branches')
map('<C-c>', extra.pickers.git_commits, 'Git Commit')
map('<C-l>', function() extra.pickers.lsp({ scope = 'references' }) end, 'Search lsp references')
map('<c-h>', mini.builtin.help, 'Help Pages')
map('<leader>t', extra.pickers.hipatterns, 'Show todo from buffers')
map('<leader>dt', extra.pickers.diagnostic, 'Show diagnostics from buffers')
