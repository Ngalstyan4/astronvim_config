-- smart-splits is part of AstroNvim core, which already maps <C-h/j/k/l> (move) and <C-arrows> (resize).
-- This file adds the tmux backend, Alt-based resize maps and extra options.
--
-- smart-splits v3 ships NO multiplexer support in core: tmux lives in a separate backend plugin
-- and must be named explicitly (no auto-detection). Without it, movement stops at Neovim's edge.
-- The tmux side is handled by the `is_vim` bindings in ~/.tmux.conf.
---@type LazySpec
return {
  "smart-splits-nvim/smart-splits.nvim",
  -- the tmux backend must not be lazy loaded: it tells tmux this pane runs Neovim when it loads
  lazy = false,
  dependencies = {
    {
      "smart-splits-nvim/backend-tmux",
      main = "smart-splits-backend-tmux",
      opts = {
        disable_nav_when_zoomed = false, -- was `disable_multiplexer_nav_when_zoomed` in v2
      },
    },
    {
      "AstroNvim/astrocore",
      opts = function(_, opts)
        local maps = opts.mappings
        -- lowercase on purpose: <M-H> would mean Alt+Shift+h.
        -- On macOS the terminal must send Option as Meta/Esc+ for these to work.
        maps.n["<M-h>"] = { function() require("smart-splits").resize_left() end, desc = "Resize split left" }
        maps.n["<M-j>"] = { function() require("smart-splits").resize_down() end, desc = "Resize split down" }
        maps.n["<M-k>"] = { function() require("smart-splits").resize_up() end, desc = "Resize split up" }
        maps.n["<M-l>"] = { function() require("smart-splits").resize_right() end, desc = "Resize split right" }
      end,
    },
  },
  opts = {
    mux = { backend = "smart-splits-backend-tmux" },
    ignored_filetypes = { "nofile", "quickfix", "qf", "prompt" },
    ignored_buftypes = { "nofile" },
  },
}
