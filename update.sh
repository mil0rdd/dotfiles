#! /usr/bin/env nix-shell
#! nix-shell -i bash -p bash

cp ~/.zshrc ./;
cp .p10k.zsh ./;
cp ~/.gitconfig ./;
rm LibreWolfBackup*;
cp "~/Documents/Restore LibreWolf/LibreWolfBackup*" ./;
cd nixos
sudo cp /etc/nixos/configuration.nix ./;
sudo cp /etc/nixos/home.nix ./;
sudo cp /etc/nixos/wallpaper.png ./;
cd ../.config;
#Fastfetch
rm -rf fastfetch;
cp -r ~/.config/fastfetch ./;
#i3
rm -rf i3;
cp -r ~/.config/i3 ./;
#Kitty
rm -rf kitty;
cp -r ~/.config/kitty ./;
#Neovim
rm -rf nvim;
cp -r ~/.config/nvim ./;
