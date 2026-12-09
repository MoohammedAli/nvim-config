-- Autocomplete menu (replaces nvim-cmp: faster, prettier, built-in snippets)
return {
  {
    "saghen/blink.cmp",
    version = "1.*", -- uses prebuilt binaries for the fast fuzzy matcher
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = {
      keymap = {
        preset = "default",
        ["<CR>"] = { "accept", "fallback" }, -- Enter accepts (like your old setup)
        ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
        ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
      },
      appearance = { nerd_font_variant = "mono" },
      completion = {
        list = { selection = { preselect = true, auto_insert = false } },
        menu = {
          -- <leader>uc toggles the auto-popup; <C-Space> always opens it manually
          auto_show = function() return vim.g.autoCompletion ~= false end,
          border = "rounded",
          draw = {
            treesitter = { "lsp" },
            columns = { { "kind_icon" }, { "label", "label_description", gap = 1 }, { "kind" } },
          },
        },
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 200,
          window = { border = "rounded" },
        },
        ghost_text = { enabled = function() return vim.g.autoCompletion ~= false end },
      },
      signature = { enabled = true, window = { border = "rounded" } },
      sources = {
        -- snippets include your own from ~/.config/nvim/snippets (type `cp` in a .cpp file)
        default = { "lazydev", "lsp", "path", "snippets", "buffer" },
        providers = {
          lazydev = { name = "LazyDev", module = "lazydev.integrations.blink", score_offset = 100 },
        },
      },
      fuzzy = { implementation = "prefer_rust_with_warning" },
    },
  },
}
