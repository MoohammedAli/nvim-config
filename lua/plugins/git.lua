-- Git signs in the left column + hunk actions
-- (Lazygit is in ui.lua via snacks: <leader>gg)
return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add = { text = "▎" },
        change = { text = "▎" },
        delete = { text = "" },
        topdelete = { text = "" },
        changedelete = { text = "▎" },
        untracked = { text = "▎" },
      },
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local function map(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
        end
        map("]h", function() gs.nav_hunk("next") end, "Next git change")
        map("[h", function() gs.nav_hunk("prev") end, "Previous git change")
        map("<leader>gp", gs.preview_hunk, "Preview change")
        map("<leader>gr", gs.reset_hunk, "Undo this change")
        map("<leader>gs", gs.stage_hunk, "Stage this change")
        map("<leader>gb", function() gs.blame_line({ full = true }) end, "Who changed this line")
        map("<leader>gd", gs.diffthis, "Diff this file")
      end,
    },
  },
}
