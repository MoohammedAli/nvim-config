-- Treesitter: real code parsing -> accurate syntax colors and indentation.
-- The `master` branch is the one that supports Neovim 0.11
-- (the new `main` branch needs Neovim 0.12).
return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    main = "nvim-treesitter.configs",
    opts = {
      ensure_installed = {
        "c", "cpp", "python",
        "javascript", "typescript", "tsx", "html", "css", "json",
        "lua", "vim", "vimdoc", "query",
        "bash", "markdown", "markdown_inline", "yaml", "regex",
      },
      auto_install = true, -- install parsers for new languages when you open them
      highlight = { enable = true },
      indent = { enable = true },
    },
  },

  -- Keeps the current function/loop header pinned at the top while you scroll
  {
    "nvim-treesitter/nvim-treesitter-context",
    event = { "BufReadPost", "BufNewFile" },
    opts = { max_lines = 3 },
  },
}
