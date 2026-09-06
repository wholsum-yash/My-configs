if status is-interactive
    # Commands to run in interactive sessions can go here

    # --- fzf ---
    source (fzf --fish | psub)

    # --- zoxide (better cd) ---
    zoxide init fish | source

    # --- thefuck ---
    thefuck --alias | source

    # --- cargo / rust PATH ---
    fish_add_path $HOME/.cargo/bin

    # --- cargo / rust PATH ---
    fish_add_path $HOME/.cargo/bin

end

# Hermes Agent — ensure ~/.local/bin is on PATH
fish_add_path "$HOME/.local/bin"
