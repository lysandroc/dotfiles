#!/usr/bin/env bash
# Bootstrap a new Mac from this repo. Safe to re-run: existing files are backed up, never deleted.
set -euo pipefail

DOTFILES="${DOTFILES:-$HOME/dotfiles}"
SCRIPTS="$DOTFILES/scripts"

# link <source> <target>: back up a real file/dir already at <target>, then symlink it
link() {
  mkdir -p "$(dirname "$2")"
  if [ -e "$2" ] && [ ! -L "$2" ]; then
    mv "$2" "$2.bak.$(date +%s)"
  fi
  ln -sfn "$1" "$2"
}

# 1. Homebrew (installs the Xcode CLT on first run and asks for your password)
if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do
  if [ -x "$b" ]; then eval "$("$b" shellenv)"; break; fi
done
brew bundle --file="$SCRIPTS/Brewfile"

# 2. Config symlinks
link "$SCRIPTS/Brewfile"       "$HOME/Brewfile"
link "$SCRIPTS/.gitconfig"     "$HOME/.gitconfig"
link "$SCRIPTS/.zshrc"         "$HOME/.zshrc"
link "$SCRIPTS/.tmux.conf"     "$HOME/.tmux.conf"
link "$SCRIPTS/neovim.lua"     "$HOME/.config/nvim/init.lua"
link "$SCRIPTS/lua"            "$HOME/.config/nvim/lua"
link "$SCRIPTS/lazy-lock.json" "$HOME/.config/nvim/lazy-lock.json"

# 3. tmux plugin manager + plugins (resurrect, continuum, theme)
if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
  git clone --depth 1 https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
fi
"$HOME/.tmux/plugins/tpm/bin/install_plugins" \
  || echo "tmux plugins not installed: open tmux and press prefix + I"

# 4. asdf node plugin (nvim LSPs need node)
asdf plugin list 2>/dev/null | grep -qx nodejs || asdf plugin add nodejs

# zsh plugins need no step here: zinit installs itself on the first shell start.

echo
echo "Done. Next steps:"
echo "  1. Open a NEW terminal (zinit installs the zsh plugins on first start)."
echo "  2. Node for nvim:  asdf install nodejs latest && asdf set --home nodejs latest"
echo "  3. Then open nvim once (:Lazy sync) and tmux once."
if [ ! -f "$HOME/.ssh/github.pub" ]; then
  echo
  echo "WARNING: ~/.ssh/github.pub is missing. .gitconfig signs every commit with it,"
  echo "         so 'git commit' will fail until you copy your ~/.ssh keys."
fi
