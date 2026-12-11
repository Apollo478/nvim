local map = vim.keymap.set

-- Remove LazyVim's file explorer mappings
pcall(vim.keymap.del, "n", "<leader>e")
pcall(vim.keymap.del, "n", "<leader>E")

-- File navigation
map("n", "<leader>pv", "<cmd>Ex<CR>", { desc = "File explorer (netrw)" })

-- Move selected lines
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")

-- Telescope
map("n", "<leader>pf", function()
  require("telescope.builtin").find_files()
end)

map("n", "<C-p>", function()
  require("telescope.builtin").git_files()
end)

map("n", "<leader>ps", function()
  require("telescope.builtin").grep_string({
    search = vim.fn.input("Grep > "),
  })
end)

-- Git
map("n", "<leader>gs", "<cmd>Git<CR>")

-- LSP
map("n", "gd", vim.lsp.buf.definition)
map("n", "gu", vim.lsp.buf.references)
map("n", "vca", vim.lsp.buf.code_action)
map("n", "vrn", vim.lsp.buf.rename)
map("n", "K", vim.lsp.buf.hover)

-- Trouble
map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>")
map("n", "<leader>xw", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>")
map("n", "<leader>xq", "<cmd>Trouble qflist toggle<CR>")
map("n", "<leader>xl", "<cmd>Trouble loclist toggle<CR>")
map("n", "gR", "<cmd>Trouble lsp_references toggle<CR>")

-- Undotree
map("n", "<leader>u", "<cmd>UndotreeToggle<CR>")
local harpoon = require("harpoon")

for _, key in ipairs({
  "<C-h>",
  "<C-j>",
  "<C-k>",
  "<C-l>",
  "<C-e>",
}) do
  pcall(vim.keymap.del, "n", key)
end

vim.keymap.set("n", "<leader>a", function()
  harpoon:list():add()
end, { desc = "Harpoon Add File" })

vim.keymap.set("n", "<C-e>", function()
  harpoon.ui:toggle_quick_menu(harpoon:list())
end, { desc = "Harpoon Menu" })

vim.keymap.set("n", "<C-h>", function()
  harpoon:list():select(1)
end, { desc = "Harpoon File 1" })

vim.keymap.set("n", "<C-j>", function()
  harpoon:list():select(2)
end, { desc = "Harpoon File 2" })

vim.keymap.set("n", "<C-k>", function()
  harpoon:list():select(3)
end, { desc = "Harpoon File 3" })

vim.keymap.set("n", "<C-l>", function()
  harpoon:list():select(4)
end, { desc = "Harpoon File 4" })

vim.keymap.set("n", "<C-S-P>", function()
  harpoon:list():prev()
end, { desc = "Harpoon Previous" })

vim.keymap.set("n", "<C-S-N>", function()
  harpoon:list():next()
end, { desc = "Harpoon Next" })
