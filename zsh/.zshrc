# --- ENVIRONMENT ---
export EDITOR="nvim"

# --- ALIASES ---
alias vim="nvim"
alias l="ls -AhlGp"
alias va='[ -f .venv/bin/activate ] && source .venv/bin/activate || echo "no venv here"'
alias vd='deactivate 2>/dev/null || echo "no venv active"'

# --- PLUGINS (via Brew) ---
# Provides autosuggestions (ghost text from history)
source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

# Provides syntax highlighting (colors commands as you type)
source "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" # colorize

# --- TOOLS ---
eval "$(fnm env --use-on-cd)"
eval "$(zoxide init zsh)"
eval "$(starship init zsh)"
