This is a shell script for running all update commands on my Arch installs. It covers updating
pacman packages, AUR packages (via `paru`), neovim plugins (via Lazy.nvim), Rust/Cargo (via
`rustup`), and serena (via `uv`). More may be added later (such as `pip` packages, etc). This is
not meant to be a general purpose utility - It is specific to my system setup. But it likely can
be adapted pretty easily to other user's systems, however it doesn't do anything complicated so
other user's could easily write their own script.
