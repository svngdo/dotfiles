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
alias gb "git branch --all"
alias gf "git fetch --prune"
alias gp "git pull"
alias gP "git push"
alias gco "git checkout"
alias gsw "git switch"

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
