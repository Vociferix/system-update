#!/bin/sh

YES=false
case "$1" in
    -[Yy]|--[Yy][Ee][Ss])
        YES=true
        ;;
    -h|--help|-?)
        echo "Usage: system-update [-y]"
        echo ""
        echo "Options:"
        echo "  -y|--yes    Perform all updates (does not override prompts for inidivudal package managers)"
        echo ""
        exit
        ;;
esac

prompt () {
    if $YES; then
        return 0
    fi

    local msg="$1"

    while true; do
        read -p "$msg (Y/n): " yn
        case $yn in
            [Yy]*)
                return 0
                ;;
            [Nn]*)
                return 1
                ;;
            "")
                return 0
                ;;
            *)
                echo "Please answer yes or no."
                ;;
        esac
    done
}

if prompt "Perform for pacman updates (requires sudo)?"; then
    sudo pacman -Syu || exit
fi

if prompt "Perform for paru updates?"; then
    paru -Syu || exit
fi

if prompt "Perform for serena updates?"; then
    uv tool upgrade serena-agent || exit
fi

if prompt "Perform rustup updates?"; then
    rustup update
fi

if prompt "Perform neovim plugin updates?"; then
    nvim --headless "+Lazy! sync" +qa
fi
