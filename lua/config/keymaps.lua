-- General keymaps (plugin keymaps live in their plugin files).
-- Press <Space> and wait: which-key shows everything available.
local map = vim.keymap.set

-- Your originals
map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit window" })

-- Clear search highlight
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

-- Move between splits with Ctrl + h/j/k/l
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Buffers (shown as tabs at the top)
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })

-- Move selected lines up/down
map("v", "J", ":m '>+1<cr>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<cr>gv=gv", { desc = "Move selection up" })

-- Keep selection when indenting
map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })

-- Keep cursor centred when jumping half pages / search results
map("n", "<C-d>", "<C-d>zz", { desc = "Half page down" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up" })
map("n", "n", "nzzzv", { desc = "Next search result" })
map("n", "N", "Nzzzv", { desc = "Previous search result" })

-- Diagnostics
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line diagnostics" })

-- Toggle format on save
map("n", "<leader>uf", function()
  vim.g.formatOnSave = not vim.g.formatOnSave
  vim.notify("Format on save: " .. (vim.g.formatOnSave and "ON" or "OFF"))
end, { desc = "Toggle format on save" })

-- Toggle autocomplete popup (menu still opens manually with Ctrl+Space)
map("n", "<leader>uc", function()
  vim.g.autoCompletion = vim.g.autoCompletion == false
  vim.notify("Autocomplete popup: " .. (vim.g.autoCompletion and "ON" or "OFF (Ctrl+Space to open)"))
end, { desc = "Toggle autocomplete popup" })

-- Run the current file (C++: compile with warnings then run; Python: run)
map("n", "<leader>cr", function()
  vim.cmd("write")
  local file = vim.fn.shellescape(vim.fn.expand("%:p"))
  local exe = vim.fn.shellescape(vim.fn.expand("%:p:r"))
  local ft = vim.bo.filetype
  local cmd
  if ft == "cpp" then
    cmd = "g++ -std=c++17 -O2 -Wall -Wextra -DLOCAL " .. file .. " -o " .. exe .. " && " .. exe
  elseif ft == "c" then
    cmd = "gcc -O2 -Wall " .. file .. " -o " .. exe .. " && " .. exe
  elseif ft == "python" then
    cmd = "python3 " .. file
  elseif ft == "javascript" then
    cmd = "node " .. file
  else
    vim.notify("No run command for filetype: " .. ft, vim.log.levels.WARN)
    return
  end
  -- Float stays open after the program ends so you can read the output; press q to close
  Snacks.terminal(cmd, {
    interactive = false,
    start_insert = true, -- so you can type input right away
    auto_close = false,
    win = { position = "float", border = "rounded" },
  })
end, { desc = "Run current file" })
