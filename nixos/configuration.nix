{ config, pkgs, ... }:

{
  imports = [
  ./hardware-configuration.nix
  <home-manager/nixos>
  ];
  
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  hardware.graphics = {
      enable = true;
      enable32Bit = true;
  };
  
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
        dmenu #application launcher
        i3blocks#status bar
        i3lock-color#locker
        pamixer#sound manager
        xautolock#auto locker
        brightnessctl#brightness manager
        xclip#clipboard
     ];
    };

    displayManager.lightdm.greeters.mini = {
        enable = true;
        user = "zed";
           extraConfig = ''
               [greeter]
               show-password-label = false
               [greeter-theme]
               background-image = "/etc/nixos/.wallpaper.webp"
               '';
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
  i18n.defaultLocale = "en_US.UTF-8";

  # Open firewall port 53317 (TCP/UDP)
  networking.firewall.allowedTCPPorts = [ 53317 ];
  networking.firewall.allowedUDPPorts = [ 53317 ];
 
  environment.variables.JAVA_HOME = "${pkgs.openjdk25}";


  # Install requested packages
  environment.systemPackages = with pkgs; [
    kitty
    libreoffice
    gimp
    openjdk25
    rustup
    feh
    kdePackages.dolphin
    wine
    maven
    gradle
    home-manager
    (builtins.getFlake "/etc/nixos/drift").packages.${pkgs.system}.default
    gcc
    gnumake
    flameshot
    file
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

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  
  system.copySystemConfiguration = true;

  system.stateVersion = "26.05";
  
  home-manager.users.zed = import /etc/nixos/home.nix;
  
}

