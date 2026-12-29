{ pkgs, ... }: {
  programs.hyprland.enable = true;
  programs.firefox.enable = true;
  services.displayManager.ly.enable = true;
  services.udisks2.enable = true;
  environment.systemPackages = with pkgs; [
    kitty
    hyprlauncher
    kdePackages.dolphin
    kdePackages.kio-extras
    kdePackages.breeze-icons
    libmtp
    imv
    mpv
    kdePackages.ffmpegthumbs # Men
    grim
    slurp
  ];

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
      xdg-desktop-portal-gtk # Fallback portal untuk dialog aplikasi GTK/Firefox
    ];
  };

  fonts.packages = with pkgs; [
    nerd-fonts.iosevka
    nerd-fonts.symbols-only
  ];
}
