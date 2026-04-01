# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Theme — uses custombira (included in this repo's zsh/themes/)
ZSH_THEME="custombira"

# Plugins
# - git: git aliases and functions
# - z: frecency-based directory jumping
# - zsh-autosuggestions: fish-like autosuggestions (installed via setup.sh)
# - fzf: fuzzy finder integration (installed via brew)
plugins=(git z zsh-autosuggestions fzf)

source $ZSH/oh-my-zsh.sh

# --- zplug + Pure prompt (overlays on top of custombira) ---
export ZPLUG_HOME=$(brew --prefix)/opt/zplug
source $ZPLUG_HOME/init.zsh
zplug "mafredri/zsh-async", from:github
zplug "sindresorhus/pure", use:pure.zsh, from:github, as:theme
zplug load
if ! zplug check --verbose; then
    printf "Install? [y/N]: "
    if read -q; then
        echo; zplug install
    fi
fi

# --- Tool setup ---
eval $(/opt/homebrew/bin/brew shellenv)

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

export PATH="$HOME/.yarn/bin:$HOME/.config/yarn/global/node_modules/.bin:$PATH"

# --- Local overrides (not tracked by git) ---
# Put machine-specific config (work tokens, aliases, etc.) in ~/.zshrc.local
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
