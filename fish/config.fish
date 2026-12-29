source /usr/share/cachyos-fish-config/cachyos-config.fish

if status is-interactive
    # Commands to run in interactive sessions can go here

    # --- fzf ---
    source (fzf --fish | psub)

    # --- zoxide (better cd) ---
    zoxide init fish | source

    # --- thefuck ---
    thefuck --alias | source

end

# --- cargo / rust PATH ---
fish_add_path $HOME/.cargo/bin

# adding starship
starship init fish | source

# adding bun
fish_add_path $HOME/.bun/bin

# adding go
fish_add_path $HOME/go/bin

# adding CUDA
fish_add_path /opt/cuda/bin

# adding w3m browser for TUI-Browsing
set -gx BROWSER w3m

# setting up docker as distrobox's container image
set -Ux DBX_CONTAINER_MANAGER docker

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end

# Added by Antigravity CLI installer
set -gx PATH "/home/wholsum/.local/bin" $PATH
