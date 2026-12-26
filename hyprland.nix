{ pkgs, ... }: {
  programs.hyprland.enable = true;
  programs.firefox.enable = true;
  services.displayManager.ly.enable = true;
  environment.systemPackages = with pkgs; [
    kitty
    hyprlauncher
  ];
}
