# ~/.zshrc

# --- History ---
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt append_history share_history hist_ignore_dups hist_reduce_blanks

# --- Prompt ---
autoload -Uz promptinit && promptinit
PROMPT='%F{green}%n@%m%f:%F{blue}%~%f%# '

# --- Options ---
setopt auto_cd
setopt correct
setopt extended_glob

# --- Completion ---
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select

# --- Aliases ---
alias ll='ls -alF --color=auto'
alias la='ls -A --color=auto'
alias ..='cd ..'
alias ...='cd ../..'
alias grep='grep --color=auto'
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate -20'
alias gd='git diff'
alias dps='docker ps'
alias dpsa='docker ps -a'
alias di='docker images'
alias vi='nvim'
alias vim='nvim'
alias fd='fdfind'
alias l='ls -CF --color=auto'
alias drm='docker rm'
alias drmi='docker rmi'

# --- Environment ---
export EDITOR=nvim
export VISUAL=nvim
export TERM=xterm-256color
export PATH="$HOME/.local/bin:$PATH"

# --- nvm ---
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && source "$NVM_DIR/bash_completion"

# --- fzf ---
[ -f /usr/share/doc/fzf/examples/key-bindings.zsh ] && \
    source /usr/share/doc/fzf/examples/key-bindings.zsh

# --- WSL interop ---
if grep -qi microsoft /proc/version 2>/dev/null; then
    export PATH="$PATH:/mnt/c/Windows/System32"
    alias open='explorer.exe .'
fi

# --- Machine-local overrides ---
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
