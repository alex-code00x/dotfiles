{ pkgs, ... }: {
  programs.niri.enable = true;
  services.displayManager.ly.enable = true;
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  environment.systemPackages = with pkgs; [
    alacritty
    fuzzel
    nautilus
  ];
}
