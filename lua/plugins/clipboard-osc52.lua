-- ensures that I can copy things inside nvim running inside tmux, docker or ssh
-- originally from https://github.com/neovim/neovim/discussions/29350#discussioncomment-10299517
-- Neovim 0.10+ ships the same tmux and OSC 52 providers built in, so selecting them by name is enough.
-- "tmux" = `tmux load-buffer -w -` / `tmux refresh-client -l && sleep 0.05 && tmux save-buffer -`
if vim.env.TMUX then
  vim.g.clipboard = "tmux"
elseif vim.env.SSH_TTY or vim.env.container or vim.fn.filereadable "/.dockerenv" == 1 then
  vim.g.clipboard = "osc52"
end

return {}
