local init_call = { "./install", "--all" }
if vim.fn.has("win32") == 1 then
    init_call = { "pwsh", "install.ps1" }
end

vim.pack.add({
    { src = "https://github.com/junegunn/fzf" } }, {
    load = function(ev)
        local ok, _, _ = os.execute('which fzf')
        if ok ~= 0 then
            vim.system(init_call, { cwd = ev.path })
        end
    end
})

vim.api.nvim_create_autocmd('PackChanged', {
    pattern = '*',
    callback = function(ev)
        print(ev.data.spec.name, ev.data.kind)
        if ev.data.spec.name == "fzf" then
            vim.system(init_call, { cwd = ev.data.path })
        end
    end,
    desc = 'Update fzf'
})
