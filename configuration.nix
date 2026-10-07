{ config, pkgs, ... }:

{
  imports = [
  ./hardware-configuration.nix
  ];
  
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  
  # Enable SSH
  programs.ssh.startAgent = true;

  # Enable Zsh and set it as default
  programs.zsh = {
  enable = true;
  enableAutosuggestions = true;
  interactiveShellInit = ''
    source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
    [[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh
  '';
  };

  users.defaultUserShell = pkgs.zsh;

  services.pipewire = {
  enable = true;
  alsa.enable = true;
  alsa.support32Bit = true;
  pulse.enable = true;
  jack.enable = true;
  };
 
  services.printing.enable = true; # CUPS for printers
  hardware.bluetooth.enable = true; # Bluetooth support

  # Enable KDE Plasma and SDDM greeter
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Enable networking
  time.timeZone = "Europe/Paris";
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  
  # Set language and keyboard
  services.xserver.xkb = {
    layout = "fr";
  };
  i18n.defaultLocale = "fr_FR.UTF-8";

  # Open firewall port 53317 (TCP/UDP)
  networking.firewall.allowedTCPPorts = [ 53317 ];
  networking.firewall.allowedUDPPorts = [ 53317 ];

  # Install requested packages
  environment.systemPackages = with pkgs; [
    librewolf
    git
    delta
    btop
    alacritty
    arduino-ide
    vscodium
    neovim
    prismlauncher
    libreoffice
    gimp
    vlc
    vim
    gimp
    openjdk25
    zsh-powerlevel10k
    fastfetch
    localsend
    rustup
    wine
    ];

  # Define user 'zed' with superuser (wheel) privileges
  users.users.zed = {
    isNormalUser = true;
    description = "Zed";
    extraGroups = [ "wheel" "networkmanager" "video" "audio" ];
  };

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
    };
  
  system.copySystemConfiguration = true;

  system.stateVersion = "25.11";
}
