export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/go/bin:$PATH"

# Raise soft open-file descriptor limit (macOS defaults to 256) so Neovim LSPs, file watchers, and ripgrep don't hit EMFILE.
ulimit -n 8192

