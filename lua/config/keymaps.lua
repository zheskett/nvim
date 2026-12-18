-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

require("which-key").add({
  { "zq", desc = "Add multicursors with a motion", mode = { "n", "x" } },
})

-- pi-nvim
require("which-key").add({
  { "<leader>a", group = "ai", mode = { "n", "v" } },
})

-- pi-nvim
require("which-key").add({
  { "<leader>a", group = "ai", mode = { "n", "v" } },
})

-- Use <Cmd>...<CR> for commands without range support: a ":Cmd<CR>" mapping
-- gets '<,'> prepended in visual mode and fails with E481.
vim.keymap.set({ "n", "v" }, "<leader>ap", ":Pi<CR>", { silent = true, desc = "Send Dialog" })
vim.keymap.set({ "n", "v" }, "<leader>al", "<Cmd>PiSend<CR>", { silent = true, desc = "Send Line" })
vim.keymap.set({ "n", "v" }, "<leader>af", "<Cmd>PiSendFile<CR>", { silent = true, desc = "Send File" })
vim.keymap.set({ "n", "v" }, "<leader>as", ":PiSendSelection<CR>", { silent = true, desc = "Send Selection" })
vim.keymap.set({ "n", "v" }, "<leader>ab", "<Cmd>PiSendBuffer<CR>", { silent = true, desc = "Send Buffer" })
vim.keymap.set({ "n", "v" }, "<leader>ai", "<Cmd>PiPing<CR>", { silent = true, desc = "Ping" })
