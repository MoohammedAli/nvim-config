-- Everything you see: statusline, buffer tabs, dashboard, notifications,
-- indent guides, keymap hints, cursor trail.
return {
  -- Statusline
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    event = "VeryLazy",
    opts = {
      options = {
        theme = "catppuccin-mocha",
        globalstatus = true,
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
        disabled_filetypes = { statusline = { "snacks_dashboard" } },
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    },
  },

  -- Buffer tabs along the top
  {
    "akinsho/bufferline.nvim",
    version = "*",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons", "catppuccin" },
    config = function()
      require("bufferline").setup({
        highlights = require("catppuccin.special.bufferline").get_theme(),
        options = {
          diagnostics = "nvim_lsp",
          always_show_bufferline = false, -- hide when only one file is open
          close_command = function(n)
            Snacks.bufdelete(n)
          end,
          offsets = {
            { filetype = "neo-tree", text = "Explorer", highlight = "Directory", text_align = "left" },
          },
        },
      })
    end,
  },

  -- snacks.nvim: dashboard, notifications, indent guides, nicer input boxes, lazygit
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      bigfile = { enabled = true }, -- keeps huge files fast
      quickfile = { enabled = true },
      dashboard = { enabled = true },
      indent = { enabled = true }, -- indent guides + current scope highlight
      input = { enabled = true },
      notifier = { enabled = true, timeout = 3000 },
      words = { enabled = true }, -- highlights other uses of the word under the cursor
      scope = { enabled = true },
      lazygit = { enabled = true },
      terminal = { enabled = true },
    },
    keys = {
      { "<leader>gg", function() Snacks.lazygit() end, desc = "Lazygit" },
      { "<leader>gl", function() Snacks.lazygit.log() end, desc = "Git log (lazygit)" },
      { "<leader>bd", function() Snacks.bufdelete() end, desc = "Delete buffer" },
      { "<leader>n", function() Snacks.notifier.show_history() end, desc = "Notification history" },
    },
  },

  -- Shows available keymaps when you press <Space> (or any prefix) and wait
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "modern",
      spec = {
        { "<leader>b", group = "buffer" },
        { "<leader>c", group = "code" },
        { "<leader>f", group = "find" },
        { "<leader>g", group = "git" },
        { "<leader>p", group = "problem (CP)" },
        { "<leader>u", group = "toggle" },
        { "<leader>x", group = "diagnostics" },
      },
    },
  },

  -- Cursor trail (your original settings)
  {
    "sphamba/smear-cursor.nvim",
    event = "VeryLazy",
    opts = {
      smear_between_buffers = true,
      smear_between_neighbor_lines = true,
      scroll_buffer_space = true,
      legacy_computing_symbols_support = false,
      smear_insert_mode = true,
      smear_to_cmd = true,
      stiffness = 0.6,
      trailing_stiffness = 0.4,
    },
  },
}
