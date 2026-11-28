-- AstroUI provides the basis for configuring the AstroNvim User Interface
-- Configuration documentation can be found with `:h astroui`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

---@type LazySpec
return {
  "AstroNvim/astroui",
  ---@type AstroUIOpts
  opts = {
    -- change colorscheme
    colorscheme = "astrodark",
    -- AstroUI allows you to easily modify highlight groups easily for any and all colorschemes
    -- NOTE: each entry REPLACES the whole highlight group, so `Normal = { bg = ... }` alone would
    -- drop the theme's foreground color (that broke `:checkhealth snacks`). The function form runs
    -- after the colorscheme loads, so we can extend the theme's existing definition instead.
    highlights = {
      init = function() -- overrides highlights in all themes
        local function extend(group, spec)
          return vim.tbl_extend("force", vim.api.nvim_get_hl(0, { name = group, link = false }), spec)
        end
        return {
          Normal = extend("Normal", { bg = "#111111" }),
          NormalNC = extend("NormalNC", { bg = "#26282D" }),
          -- nvim-treesitter-context
          TreesitterContext = { bg = "#2F3A46" },
          TreesitterContextLineNumber = extend("LineNr", { bg = "#2F3A46" }),
          TreesitterContextLineNumberBottom = { underline = true, sp = "Grey" },
        }
      end,
      astrodark = { -- a table of overrides/changes when applying the astrotheme theme
        -- TODO: There is some kind of nvim bug on linux when italic=true. Then, on linux fg and bg get reversed/inverted
        -- use this to demonstrate an issue interactively
        --  1. open a C file and write a comment line // comment
        --  2. run :hi Comment gui=underline,italic,reverse
        --  3. run some permutations of the above to see that italic comes with implicit reverse,
        --    - that is removing reverse does not bring back the colors
        Comment = { fg = "#aaaaaa", bg = "none", italic = false },
      },
    },
    -- Icons can be configured throughout the interface
    icons = {
      -- configure the loading of the lsp in the status line
      LSPLoading1 = "⠋",
      LSPLoading2 = "⠙",
      LSPLoading3 = "⠹",
      LSPLoading4 = "⠸",
      LSPLoading5 = "⠼",
      LSPLoading6 = "⠴",
      LSPLoading7 = "⠦",
      LSPLoading8 = "⠧",
      LSPLoading9 = "⠇",
      LSPLoading10 = "⠏",
    },
  },
}
