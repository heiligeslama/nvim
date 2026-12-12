return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    bigfile = { enabled = true },
    notifier = { enabled = true },
    picker = { enabled = true },
    input = { enabled = true },
  },
  keys = {
    -- Top Pickers & Explorer
    { "<C-p>", function() Snacks.picker.smart() end, desc = "Smart Find Files" },
    { "<C-b>,", function() Snacks.picker.buffers() end, desc = "Buffers" },
    { "<C-g>/", function() Snacks.picker.grep() end, desc = "Grep" },
    { "<c-r>:", function() Snacks.picker.command_history() end, desc = "Command History" },
    -- git
    { "<C-t>", function() Snacks.picker.git_branches() end, desc = "Git Branches" },
    { "<C-l>", function() Snacks.picker.git_log() end, desc = "Git Log" },
    { "<c-h>", function() Snacks.picker.help() end, desc = "Help Pages" },
    { "gd", function() Snacks.picker.lsp_definitions() end, desc = "Goto Definition" },
    { "gD", function() Snacks.picker.lsp_declarations() end, desc = "Goto Declaration" },
    { "gr", function() Snacks.picker.lsp_references() end, nowait = true, desc = "References" },
    { "gI", function() Snacks.picker.lsp_implementations() end, desc = "Goto Implementation" },
    { "gy", function() Snacks.picker.lsp_type_definitions() end, desc = "Goto T[y]pe Definition" },
    { "gai", function() Snacks.picker.lsp_incoming_calls() end, desc = "C[a]lls Incoming" },
    { "gao", function() Snacks.picker.lsp_outgoing_calls() end, desc = "C[a]lls Outgoing" },
  },
}
