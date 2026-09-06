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

# Homebrew
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"

# LLVM tools: clangd, clang-format, etc.
export PATH="$(brew --prefix llvm)/bin:$PATH"

# Go-installed tools: gopls, dlv, etc.
export PATH="$(go env GOPATH)/bin:$PATH"

# npm global executables
export PATH="$(npm prefix --global)/bin:$PATH"

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc
export PATH="$(brew --prefix lldb)/bin:$PATH"
