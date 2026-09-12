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

    # adding pokeget path to config.fish
    set -gx PATH $HOME/.local/bin $PATH

    function fish_greeting
        bash ~/.local/bin/pokemon.sh
    end

end

# Hermes Agent — ensure ~/.local/bin is on PATH
fish_add_path "$HOME/.local/bin"
