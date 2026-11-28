-- originally from https://github.com/neovim/neovim/discussions/29350#discussioncomment-10299517
-- Clipboard over ssh / in containers.
-- Locally (macOS, inside tmux or not) Neovim already picks pbcopy/pbpaste by itself, so do nothing.
local remote = vim.env.SSH_TTY or vim.env.SSH_CONNECTION or vim.env.container or vim.fn.filereadable "/.dockerenv" == 1
if not remote then return {} end

if vim.env.TMUX then
  -- copy into tmux's buffer; `-w` also forwards it to the local terminal via OSC 52 (`set-clipboard on`).
  -- paste straight from tmux's buffer (no `refresh-client -l`, which asks the terminal to READ the
  -- clipboard over OSC 52: iTerm2 doesn't answer that, Ghostty shows a permission prompt).
  local copy, paste = { "tmux", "load-buffer", "-w", "-" }, { "tmux", "save-buffer", "-" }
  vim.g.clipboard = {
    name = "tmux (remote)",
    copy = { ["+"] = copy, ["*"] = copy },
    paste = { ["+"] = paste, ["*"] = paste },
  }
else
  -- copy via OSC 52; paste what Neovim itself last copied instead of asking the terminal to read the
  -- clipboard (see :h clipboard-osc52). Paste text from other apps with the terminal's own Cmd-V.
  local osc52 = require "vim.ui.clipboard.osc52"
  local last = {}
  local function copy(reg)
    local send = osc52.copy(reg)
    return function(lines, regtype)
      last[reg] = { lines, regtype }
      send(lines, regtype)
    end
  end
  local function paste(reg)
    return function() return last[reg] or { {}, "v" } end
  end
  vim.g.clipboard = {
    name = "OSC 52 (copy only)",
    copy = { ["+"] = copy "+", ["*"] = copy "*" },
    paste = { ["+"] = paste "+", ["*"] = paste "*" },
  }
end

return {}
