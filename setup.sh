echo "installing x11-repo"
pkg install x11-repo

echo "Installing proot-distro"
pkg install proot-distro

echo "Install debian"
proot-distro install degian

curl -sS https://webi.sh/nerdfont | sh; \
source ~/.config/envman/PATH.env
