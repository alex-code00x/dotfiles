{pkgs,...}:{
programs.niri.enable = true;
services.displayManager.ly.enable = true;
   environment.systemPackages = with pkgs; [
   alacritty
   fuzzel
   ];
}
