-- ============================================================
-- Neovim config — Mohammed
-- Layout:
--   lua/config/   options, keymaps, autocmds, lazy bootstrap
--   lua/plugins/  one file per area (ui, lsp, cp, git, ...)
--   snippets/     custom snippets (cpp.json -> type `cp`)
--   templates/    file template for CompetiTest received problems
-- ============================================================

require("config.options") -- leader key + editor options (must be first)
require("config.lazy") -- plugin manager + all plugins
require("config.keymaps") -- general keymaps
require("config.autocmds") -- small automations
