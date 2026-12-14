vim.pack.add({
    'https://github.com/nvim-treesitter/nvim-treesitter',
    'https://github.com/nvim-treesitter/nvim-treesitter-context',
})

local pattern = {
    "c",
    "cpp",
    "rust",
    "lua",
    "vim",
    "vimdoc",
    "query",
    "python",
    "diff",
    "git_rebase",
    "go",
    "gomod",
    "gosum",
    "gowork",
    "css",
    "html",
    "javascript",
    "latex",
    "scss",
    "svelte",
    "tsx",
    "typst",
    "vue",
    "regex"
}

require('nvim-treesitter').setup()
require("nvim-treesitter").install(pattern)

vim.api.nvim_create_autocmd('FileType', {
    pattern = pattern,
    callback = function(ev)
        require("nvim-treesitter").install({ ev.match })
        vim.treesitter.start()
    end,
})

vim.api.nvim_create_autocmd('PackChanged', {
    pattern = '*',
    callback = function(ev)
        if ev.data.spec.name == "nvim-treesitter" then
            vim.cmd.TSUpdate()
        end
    end,
    desc = 'Update treesitter'
})
