{ config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  home.username = "zed";
  home.homeDirectory = "/home/zed";

  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
 home.stateVersion = "26.05";

 programs.home-manager.enable = true;

  home.packages = with pkgs; [
  librewolf
  kitty
  git
  mpv
  neovim
  vim
  helix
  vscodium
  arduino-ide
  bat
  tree
  delta
  btop
  eza
  zoxide
  rustup
  zsh-powerlevel10k
  fastfetch
  localsend
  prismlauncher
  doing
  qbittorrent
  opencode

  cmatrix
  libcaca
  cbonsai
  pipes-rs
  ];
}

