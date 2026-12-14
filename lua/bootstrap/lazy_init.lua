local init_call = { "./install", "--all" }
if vim.fn.has("win32") == 1 then
    init_call = { "pwsh", "install.ps1" }
end

vim.api.nvim_create_autocmd('PackChanged', {
    pattern = '*',
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if name == "fzf" and kind ~= "delete" then
            vim.system(init_call, { cwd = ev.data.path })
            vim.notify(name .. " " .. kind .. " done")
        elseif name == "nvim-treesitter" and kind ~= "delete" then
            vim.cmd.packadd("nvim-treesitter")
            require("nvim-treesitter").setup()
            require("nvim-treesitter").install(Pattern)
            vim.cmd.TSUpdate()
            vim.notify(name .. " " .. kind .. " done")
        end
    end,
    desc = 'Update/Initalize packages'
})


vim.pack.add({
    { src = 'https://github.com/nvim-mini/mini.nvim', version = 'stable' },
})
