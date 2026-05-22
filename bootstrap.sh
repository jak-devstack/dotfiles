#!/usr/bin/env bash
# bootstrap.sh — run once on a fresh WSL install
# Idempotent: safe to re-run
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
NVM_VERSION="${NVM_VERSION:-v0.40.1}"

# ---------------------------------------------------------------------------
# 1. apt packages
# ---------------------------------------------------------------------------
echo "==> Adding GitHub CLI apt repo..."
if [ ! -f /etc/apt/sources.list.d/github-cli.list ]; then
    curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg \
        | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
    sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" \
        | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
fi

echo "==> Updating apt..."
sudo apt-get update -qq

echo "==> Installing apt packages..."
grep -v '^[[:space:]]*#\|^[[:space:]]*$' "$DOTFILES/packages/apt.txt" \
    | xargs sudo apt-get install -y --no-install-recommends

# ---------------------------------------------------------------------------
# 2. nvm + Node.js LTS
# ---------------------------------------------------------------------------
echo "==> Installing nvm ${NVM_VERSION}..."
if [ ! -d "$HOME/.nvm" ]; then
    curl -fsSL "https://raw.githubusercontent.com/nvm-sh/nvm/${NVM_VERSION}/install.sh" | bash
fi

export NVM_DIR="$HOME/.nvm"
set +u  # nvm.sh is not nounset-safe
# shellcheck source=/dev/null
[ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
set -u

echo "==> Installing Node.js LTS..."
nvm install --lts
nvm use --lts

# ---------------------------------------------------------------------------
# 3. npm global packages
# ---------------------------------------------------------------------------
echo "==> Installing npm packages..."
grep -v '^[[:space:]]*#\|^[[:space:]]*$' "$DOTFILES/packages/npm.txt" \
    | xargs npm install -g

# ---------------------------------------------------------------------------
# 4. Symlink dotfiles
# ---------------------------------------------------------------------------
echo "==> Symlinking dotfiles..."

symlink() {
    local src="$1"
    local dst="$2"
    mkdir -p "$(dirname "$dst")"
    if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
        echo "  [skip] $dst"
    elif [ -e "$dst" ] && [ ! -L "$dst" ]; then
        echo "  [warn] backing up $dst -> $dst.bak"
        mv "$dst" "$dst.bak"
        ln -sf "$src" "$dst"
        echo "  [ok]   $dst"
    else
        ln -sf "$src" "$dst"
        echo "  [ok]   $dst"
    fi
}

symlink "$DOTFILES/home/.bashrc"                    "$HOME/.bashrc"
symlink "$DOTFILES/home/.zshrc"                     "$HOME/.zshrc"
symlink "$DOTFILES/home/.gitconfig"                 "$HOME/.gitconfig"
symlink "$DOTFILES/home/.tmux.conf"                 "$HOME/.tmux.conf"
symlink "$DOTFILES/home/.config/nvim/init.vim"      "$HOME/.config/nvim/init.vim"

# ---------------------------------------------------------------------------
# 5. Neovim directories
# ---------------------------------------------------------------------------
echo "==> Creating Neovim directories..."
mkdir -p "$HOME/.local/share/nvim/backup"
mkdir -p "$HOME/.local/share/nvim/swap"
mkdir -p "$HOME/.local/share/nvim/undo"

# ---------------------------------------------------------------------------
# 6. Default shell
# ---------------------------------------------------------------------------
echo "==> Setting default shell to zsh..."
ZSH_PATH="$(command -v zsh)"
if [ "$SHELL" != "$ZSH_PATH" ]; then
    sudo chsh -s "$ZSH_PATH" "$USER"
    echo "  [ok] zsh set as default shell"
else
    echo "  [skip] zsh already default"
fi

# ---------------------------------------------------------------------------
# Done
# ---------------------------------------------------------------------------
echo ""
echo "Bootstrap complete."
echo ""
echo "Manual steps still required:"
echo "  1. git config --global user.name 'Your Name'"
echo "  2. git config --global user.email 'your@email.com'"
echo "  3. ssh-keygen -t ed25519 -C 'machine-name'"
echo "  4. cat ~/.ssh/id_ed25519.pub   # add to GitHub"
echo "  5. gh auth login               # then: gh extension install github/gh-copilot"
echo "  6. exec zsh                    # activate zsh in current terminal"
