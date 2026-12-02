local map = vim.keymap.set

-- No ex mode
map("n", "Q", "<nop>")

-- Clear search highlight
map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Move selected lines up/down
map("v", "<C-j>", ":m '>+1<CR>gv=gv", { silent = true, desc = "Move selection down" })
map("v", "<C-k>", ":m '<-2<CR>gv=gv", { silent = true, desc = "Move selection up" })

-- Diagnostics
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Line diagnostics" })
map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostics to loclist" })

-- Strip trailing whitespace (replaces vim-trailing-whitespace's :FixWhitespace)
vim.api.nvim_create_user_command("FixWhitespace", function(args)
  local view = vim.fn.winsaveview()
  vim.cmd(string.format([[keeppatterns %d,%ds/\s\+$//e]], args.line1, args.line2))
  vim.fn.winrestview(view)
end, { range = "%", desc = "Strip trailing whitespace" })
