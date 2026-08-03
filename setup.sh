if [[ -z "$TERMUX_VERSION" ]]; then
  exit
fi

echo "installing x11-repo"
pkg install x11-repo

echo "Installing proot-distro"
pkg install proot-distro

echo "Install debian"
proot-distro install debian

echo "Installing UbuntuMono Nerd Font"
curl -fsSL https://raw.githubusercontent.com/ryanoasis/nerd-fonts/master/install.sh | bash -s -- UbuntuMono

echo "Setting Termux font"
mkdir -p ~/.termux
font_file=$(find ~/.local/share/fonts -iname "*UbuntuMono*Nerd*Regular*.ttf" | head -n 1)

if [[ -z "$font_file" ]]; then
  echo "Font file not found, skipping font setup."
else
  ln -sf "$font_file" ~/.termux/font.ttf
  echo "Reloading Termux settings"
  termux-reload-settings
fi

echo "Entering Debian"
proot-distro login debian

echo "Refresh Software list (update && upgrade)"
apt update && apt upgrade -y -q=2

echo "Installing zsh"
apt install zsh -y -q=2

echo "Installing Oh My Zsh"
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

echo "Setting zsh as default shell"
chsh -s $(which zsh) $(whoami)

echo "Installing nvm"
wget -qO- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.6/install.sh | bash

export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

echo "Re-adding nvm to zsh config (Oh My Zsh overwrote .zshrc)"
cat >> ~/.zshrc << 'EOF'

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
EOF

echo "Installing Latest Node"
nvm install node

echo "Installing Neovim Deps"
apt install make gcc ripgrep fd-find unzip git xclip curl

# sudo apt update
# sudo apt install make gcc ripgrep fd-find tree-sitter-cli unzip git xclip neovim -y -q=2
#
# echo "Installing Astro Nvim Template with my configuration (this nukes existing configs, this is intended for fresh system)"
# rm -rf ~/.config/nvim ~/.local/share/nvim ~/.local/state/nvim ~/.cache/nvim
# git clone https://github.com/deviate-dv8/astro-template.git ~/.config/nvim
#
# LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | \grep -Po '"tag_name": *"v\K[^"]*')
# LAZYGIT_ARCH=$(uname -m | sed -e 's/aarch64/arm64/')
# curl -Lo lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/download/v${LAZYGIT_VERSION}/lazygit_${LAZYGIT_VERSION}_Linux_${LAZYGIT_ARCH}.tar.gz"
# tar xf lazygit.tar.gz lazygit
# sudo install lazygit -D -t /usr/local/bin/
#
# echo "Setting up keygen"
# if [ ! -f ~/.ssh/id_ed25519 ]; then
#   ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519 -N "" -C "$(whoami)@$(hostname)"
#   echo "Your Github SSH"
#   cat ~/.ssh/id_ed25519.pub
# else
#   echo "Key already exists, skipping generation"
# fi
#
# echo "run the font_setup.bat in Powershell to setup the Nerd Font"
# echo "Just manually run git config --global user.name/user.email"
#
# echo "Switching into zsh now — no reopening needed"
# exec zsh
# Todo: Fix Later
