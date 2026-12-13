local init_call = "./install --all"
local cd = "cd "
if vim.fn.has("win32") == 1 then
    init_call = "pwsh install.ps1"
    cd = "cd /D"
end

vim.pack.add({
    { src = "https://github.com/junegunn/fzf" } }, {
    load = function(ev)
        local ok, _, _ = os.execute('which fzf')
        if ok ~= 0 then
            os.execute(cd .. ev.path .. ' && ' .. init_call)
        end
    end
})
