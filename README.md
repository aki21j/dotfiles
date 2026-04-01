# dotfiles
Collection of .files for setting up a new machine.

## Quick start (macOS)
```bash
git clone <your-repo-url> ~/dotfiles
cd ~/dotfiles
bash zsh/install-zsh.sh
```

## Structure
- `zsh/` — Zsh config, Oh My Zsh plugins, custombira theme, Pure prompt via zplug
- `iterm2/` — iTerm2 preferences (lovelace color scheme, font settings)
- `i3/` — i3 tiling manager config (Linux)

## Machine-specific config
Put work tokens, aliases, and other private config in `~/.zshrc.local` — it's sourced automatically but not tracked by git.
