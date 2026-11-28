---@type LazySpec
return {
  "MeanderingProgrammer/render-markdown.nvim",
  opts = {
    latex = { enabled = false }, -- no latex parser / utftex installed
  },
  -- mini.icons is already installed by AstroNvim (nvim-mini/mini.icons)
  dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.icons" },
}
