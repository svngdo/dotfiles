set -gx PATH /opt/homebrew/bin $PATH
set -gx PATH $HOME/.bun/bin:$PATH

set -g fish_greeting

alias l "lsd --all --long --human-readable --group-dirs first --gitsort --git --blocks permission,size,date,git,name --date relative --size short --permission octal"
alias lt "lsd --long --human-readable --group-dirs first --gitsort --git --blocks permission,size,date,git,name --date relative --size short --permission octal --tree --depth 2"
alias vim "nvim"
alias cat "bat"
alias grep "rg"

# Status / history
alias gs "git status"
alias gl "git log --oneline --graph --decorate --all"

# Branch
alias gb "git branch"
alias gba "git branch --all"
alias gbd "git branch --delete"

# Fetch / pull / push
alias gf "git fetch"
alias gfp "git fetch --prune"
alias gp "git pull"
alias gP "git push"

# Checkout / switch
alias gco "git checkout"
alias gsw "git switch"

# Worktree
alias gw "git worktree"
alias gwl "git worktree list"
alias gwa "git worktree add"
alias gwm "git worktree move"
alias gwr "git worktree remove"
alias gwp "git worktree prune"

alias gg "git --git-dir=.bare"
alias ggw "git --git-dir=.bare worktree"

alias lg "lazygit"

function va
    if test -f .venv/bin/activate.fish
        source .venv/bin/activate.fish
    else
        echo "no venv here"
    end
end

function vd
    deactivate 2>/dev/null; or echo "no venv active"
end

fnm env --use-on-cd --shell fish | source

starship init fish | source
zoxide init fish | source
