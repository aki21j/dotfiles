#### Setup guide (macOS)

1. Clone this repo and run the install script:
   ```bash
   git clone <your-repo-url> ~/dotfiles
   cd ~/dotfiles
   bash zsh/install-zsh.sh
   ```

2. The script will:
   - Install Homebrew (if missing)
   - Set zsh as default shell
   - Install Oh My Zsh
   - Install `fzf` and `zplug` via Homebrew
   - Install `zsh-autosuggestions` plugin
   - Copy the `custombira` custom theme
   - Symlink `~/.zshrc` to the repo version
   - Configure iTerm2 to load preferences from `iterm2/`

3. **iTerm2**: Install from https://iterm2.com. On launch, it will automatically
   pick up the "lovelace" color scheme and other settings from `iterm2/`.

4. **Machine-specific config**: Put work tokens, aliases, etc. in `~/.zshrc.local`
   — this file is sourced by `.zshrc` but not tracked by git.

#### What's included

- **Theme**: `custombira` — a modified bira theme with box-drawing prompt
- **Plugins**: git, z, zsh-autosuggestions, fzf
- **Prompt**: Pure prompt via zplug (overlays on custombira)
- **iTerm2**: "lovelace" color scheme, Menlo-Regular 11 font, xterm-256color
