vim.pack.add({
    { src = 'https://github.com/nvim-mini/mini.completion', version = 'stable' },
    { src = 'https://github.com/neovim/nvim-lspconfig' },
})

vim.lsp.enable({
    'lua_ls',
    'ruff',
    'gopls',
    'rust_analyzer',
    'clangd',
    'nil_ls'
})

vim.lsp.config('lua_ls', {
    settings = {
        Lua = {
            workspace = {
                library = {
                    vim.env.VIMRUNTIME,
                },
            },
        },
    },
})

require('mini.completion').setup()
