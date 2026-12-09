-- Theme (matches iTerm2's Catppuccin Mocha)
return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",
        auto_integrations = true, -- styles every installed plugin automatically
        styles = {
          comments = { "italic" },
          keywords = { "italic" },
        },
      })
      vim.cmd.colorscheme("catppuccin")
    end,
  },
}
