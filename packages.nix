 { pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    nitch zsh git curl jq bat eza btop neovim killall

    pciutils lm_sensors acpi lshw

    p7zip atool exfatprogs ntfs3g

    android-tools
    yt-dlp

    wineWowPackages.stable
    appimage-run

    steam

    pavucontrol libnotify feh

    ffmpeg-full mpv audacity gimp firefox
    
    candy-icons
  ];
}
