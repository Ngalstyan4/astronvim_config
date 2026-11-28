-- This will run last in the setup process.
-- This is just pure lua so anything that doesn't
-- fit in the normal config locations above can go here

-- Remove Neovim's built-in `gr*` LSP mappings (0.11+: gra grn grr gri, 0.12+: grt grx) so that
-- `gr` (snacks LSP references picker, see plugins/astrocore.lua) fires immediately instead of
-- waiting for 'timeoutlen'. Setting them to `false` in AstroCore mappings does not delete
-- Neovim's own defaults.
for _, lhs in ipairs { "gra", "grn", "grr", "gri", "grt", "grx" } do
  pcall(vim.keymap.del, "n", lhs)
end
pcall(vim.keymap.del, "x", "gra")
