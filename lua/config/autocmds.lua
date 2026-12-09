local autocmd = vim.api.nvim_create_autocmd
local group = vim.api.nvim_create_augroup("mohammedConfig", { clear = true })

-- Briefly highlight what you yank
autocmd("TextYankPost", {
  group = group,
  callback = function()
    vim.hl.on_yank({ timeout = 200 })
  end,
})

-- Reopen files at the last cursor position
autocmd("BufReadPost", {
  group = group,
  callback = function(event)
    local mark = vim.api.nvim_buf_get_mark(event.buf, '"')
    local lineCount = vim.api.nvim_buf_line_count(event.buf)
    if mark[1] > 0 and mark[1] <= lineCount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Keep splits equal when the terminal window is resized
autocmd("VimResized", {
  group = group,
  command = "tabdo wincmd =",
})
