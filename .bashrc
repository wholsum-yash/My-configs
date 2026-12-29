#
# ~/.bashrc
#
# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
  . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
  PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# --- fzf ---
[ -f ~/.fzf.bash ] && source ~/.fzf.bash
# or: source <(fzf --bash)

# --- zoxide (better cd) ---
eval "$(zoxide init bash)"

# --- thefuck ---
eval "$(thefuck --alias)"

# --- cargo / rust PATH ---
export PATH="$HOME/.cargo/bin:$PATH"

# Go-installed tools: gopls, dlv, etc.
export PATH="$(go env GOPATH)/bin:$PATH"

# bun install -> using bun instead of npm
export PATH="/home/wholsum/.bun/bin:$PATH"

# adding starship
eval "$(starship init bash)"

# setting up docker as distrobox container manager
export DBX_CONTAINER_MANAGER=docker

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# adding w3m browser for TUI-search
export BROWSER = w3m

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

# Added by Antigravity CLI installer
export PATH="/home/wholsum/.local/bin:$PATH"
export PATH=/opt/cuda/bin:$PATH

# adding CUDA toolkit to bash PATH
export PATH="$CUDA_HOME/bin:$PATH"

# adding GO binaries to PATH
export PATH="$PATH:$(go env GOPATH)/bin"
