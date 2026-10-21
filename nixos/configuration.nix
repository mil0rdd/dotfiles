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

  services.xserver = {
    enable = true;

    desktopManager = {
      xterm.enable = false;
    };
   
    windowManager.i3 = {
      enable = true;
      extraPackages = with pkgs; [
        dmenu #application launcher most people use
        i3status # gives you the default i3 status bar
        i3blocks #if you are planning on using i3blocks over i3status
     ];
    };
  };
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
    nerd-fonts.fira-code
    fira-code
    ];

  # Fonts
  fonts.fontconfig.enable = true;
  fonts.packages = with pkgs; [
  nerd-fonts.fira-code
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
