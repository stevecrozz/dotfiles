local group = vim.api.nvim_create_augroup("user", { clear = true })

-- Create parent directories on save if they don't exist
vim.api.nvim_create_autocmd("BufWritePre", {
  group = group,
  callback = function(ev)
    if vim.bo[ev.buf].buftype ~= "" or ev.match:match("^%w+://") then return end
    vim.fn.mkdir(vim.fn.fnamemodify(ev.match, ":p:h"), "p")
  end,
})

-- Briefly highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  callback = function() vim.hl.on_yank() end,
})

-- Return to last cursor position when reopening a file
vim.api.nvim_create_autocmd("BufReadPost", {
  group = group,
  callback = function(ev)
    local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(ev.buf) then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})
