{ pkgs, ... }: {
  networking.networkmanager.wifi.powersave = false;
  programs.git.enable = true;
  programs.firefox.enable = true;
}
