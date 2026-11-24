if status is-interactive
    # Commands to run in interactive sessions can go here

    # --- fzf ---
    source (fzf --fish | psub)

    # --- zoxide (better cd) ---
    zoxide init fish | source

    # --- thefuck ---
    thefuck --alias | source

    # adding pokeget path to config.fish
    function fastfetch
        pokeget random --hide-name | command fastfetch --logo-type file-raw --logo -
    end

end

# --- cargo / rust PATH ---
fish_add_path $HOME/.cargo/bin

# Hermes Agent — ensure ~/.local/bin is on PATH
fish_add_path "$HOME/.local/bin"

# adding bun
fish_add_path $HOME/.bun/bin

# adding go
fish_add_path $HOME/go/bin

# adding CUDA
fish_add_path /opt/cuda/bin

starship init fish | source

# pi (on atomic installed via linuxbrew, else comment)
fish_add_path "home/linuxbrew/.linuxbrew/bin"

# adding w3m browser for TUI-Browsing
set -gx BROWSER w3m

# setting up docker as distrobox's container image (comment this on immutable distro)
set -Ux DBX_CONTAINER_MANAGER docker
