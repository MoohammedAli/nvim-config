-- Language servers: errors, go-to-definition, hover docs, rename...
-- Mason installs them; Neovim 0.11's built-in LSP client runs them.
return {
  {
    "mason-org/mason.nvim",
    cmd = "Mason",
    opts = { ui = { border = "rounded" } },
  },

  -- Installs formatters (used by conform.nvim in formatting.lua)
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    event = "VeryLazy",
    opts = {
      ensure_installed = { "clang-format", "prettierd", "stylua", "ruff" },
    },
  },

  -- Lua support for editing this config (knows the `vim` API)
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = { { path = "${3rd}/luv/library", words = { "vim%.uv" } } },
    },
  },

  {
    "mason-org/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
      "saghen/blink.cmp",
    },
    config = function()
      -- Rich completion capabilities for every server
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })

      -- C++: tuned for competitive programming
      vim.lsp.config("clangd", {
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          "--completion-style=detailed",
          "--header-insertion=never", -- don't auto-add #includes
          "--fallback-style=llvm",
        },
      })

      -- Installs these servers and enables them automatically
      require("mason-lspconfig").setup({
        ensure_installed = {
          "clangd", -- C / C++
          "pyright", -- Python
          "ts_ls", -- TypeScript / JavaScript / React
          "eslint", -- JS/TS lint errors inline
          "html",
          "cssls",
          "tailwindcss", -- only activates in Tailwind projects
          "jsonls",
          "lua_ls", -- this config
        },
      })

      -- How errors/warnings look: icons in the gutter, short message at line end
      local icons = { ERROR = " ", WARN = " ", INFO = " ", HINT = "󰌵 " }
      vim.diagnostic.config({
        severity_sort = true,
        underline = true,
        update_in_insert = false,
        virtual_text = { spacing = 2, prefix = "●", source = "if_many" },
        float = { border = "rounded", source = "if_many" },
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = icons.ERROR,
            [vim.diagnostic.severity.WARN] = icons.WARN,
            [vim.diagnostic.severity.INFO] = icons.INFO,
            [vim.diagnostic.severity.HINT] = icons.HINT,
          },
        },
      })

      -- Keymaps that only exist when a language server is attached.
      -- Neovim 0.11 also gives you: K (hover), grn (rename), gra (code action),
      -- grr (references), gri (implementation), [d / ]d (prev/next diagnostic)
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("mohammedLsp", { clear = true }),
        callback = function(event)
          local function map(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = event.buf, desc = desc })
          end
          map("gd", "<cmd>Telescope lsp_definitions<cr>", "Go to definition")
          map("gD", vim.lsp.buf.declaration, "Go to declaration")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("<leader>cn", vim.lsp.buf.rename, "Rename symbol")
          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if client and client.name == "clangd" then
            map("<leader>ch", "<cmd>LspClangdSwitchSourceHeader<cr>", "Switch .cpp/.h (C++)")
          end
        end,
      })
    end,
  },
}
