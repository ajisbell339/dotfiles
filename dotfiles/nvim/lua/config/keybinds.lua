vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.keymap.set("n", "<leader>cd", vim.cmd.Ex)

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("n", "<leader>cs", "<cmd>noh<cr>")

vim.keymap.set("n", "<leader>t", "<cmd>Toc<cr>")

vim.keymap.set("n", "<leader>l", "<cmd>bn<cr>")

vim.keymap.set("n", "<leader>h", "<cmd>bp<cr>")

vim.keymap.set("n", "<leader>e", "<cmd>Neotree<cr>")

vim.keymap.set("n", "<leader>-", function()
  require("yazi").yazi()
end)

vim.keymap.set("n", "<leader>d", "<cmd>Dashboard<cr>")

vim.keymap.set('n', '<leader>cf', vim.lsp.buf.format, { desc = 'Format buffer' })








