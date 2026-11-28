-- AstroCommunity: import any community modules here
-- We import this file in `lazy_setup.lua` before the `plugins/` folder.
-- This guarantees that the specs are processed before any user plugins.

---@type LazySpec
return {
  "AstroNvim/astrocommunity",
  { import = "astrocommunity.pack.typescript" },

  -- https://github.com/AstroNvim/astrocommunity/tree/main/lua/astrocommunity/pack/rust
  --  NOTE: This pack DOES not add rust_analyzer. This should be managed by rustup.
  --         To add it to rustup, run: rustup component add rust-analyzer
  { import = "astrocommunity.pack.rust" },

  { import = "astrocommunity.pack.bash" },
  { import = "astrocommunity.pack.cpp" },

  -- Base pack with basedpyright, black and isort
  { import = "astrocommunity.pack.python.base" },
  { import = "astrocommunity.pack.python.basedpyright" },

  { import = "astrocommunity.pack.html-css" },
  { import = "astrocommunity.pack.tailwindcss" },

  { import = "astrocommunity.pack.lua" },

  -- UI recipes
  { import = "astrocommunity.recipes.heirline-mode-text-statusline" }, -- NORMAL/INSERT text in statusline
  { import = "astrocommunity.recipes.heirline-clock-statusline" }, -- clock at the right end of statusline
  { import = "astrocommunity.recipes.heirline-vscode-winbar" }, -- path › file › symbol breadcrumbs winbar
  -- full diagnostic message as virtual lines under the cursor line only (virtual text elsewhere)
  { import = "astrocommunity.recipes.diagnostic-virtual-lines-current-line" },
  -- import/override with your plugins folder
}
