{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./packages.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 5;

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 22 ];
  };

  services.openssh.enable = true;

  time.timeZone = "Europe/Budapest";

  i18n.defaultLocale = "hu_HU.UTF-8";

  services.xserver.enable = true;
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;

  services.xserver.xkb.layout = "hu";
  console.keyMap = "hu";

  programs.dconf.enable = true;

  users.users.tibor = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.zsh;
  };
  programs.zsh = {
    enable = true;

    interactiveShellInit = '' source /home/tibor/.config/zsh/.zshrc '';
  };
  
  services.displayManager.autoLogin.enable = true;
  services.displayManager.autoLogin.user = "tibor";

  security.rtkit.enable = true;

  services.pulseaudio.enable = false;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.printing.enable = true;
  services.udisks2.enable = true;

  systemd.targets.sleep.enable = false;
  systemd.targets.suspend.enable = false;
  systemd.targets.hibernate.enable = false;
  systemd.targets.hybrid-sleep.enable = false;

  services.logind.lidSwitch = "ignore";
  nixpkgs.config = {
    allowUnfree = true;
    joypixels.acceptLicense = true;
  };
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    source-code-pro
    nerd-fonts.jetbrains-mono
    font-awesome_4
    joypixels
  ];
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  zramSwap.enable = true;

  environment.systemPackages = with pkgs; [
    git curl jq bat eza btop neovim killall
    pciutils lm_sensors acpi lshw
    p7zip atool exfatprogs ntfs3g
    android-tools yt-dlp
    wineWowPackages.stable appimage-run
    steam
    pavucontrol libnotify feh
    ffmpeg-full mpv audacity gimp firefox
    candy-icons
  ];
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.stateVersion = "25.05";
}
