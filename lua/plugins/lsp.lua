vim.pack.add({
    { src = 'https://github.com/neovim/nvim-lspconfig' },
    { src = 'https://github.com/nvim-mini/mini.completion', version = 'stable' },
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
            runtime = {
                version = 'LuaJIT',
            },
            workspace = {
                preloadFileSize = 10000,
                library = {
                    vim.env.VIMRUNTIME,
                },
            },
        },
    },
})

require('mini.completion').setup({
    fallback_action = '<C-x><C-f>'
})
