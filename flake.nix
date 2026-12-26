{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";
  };

  outputs = inputs: {
    nixosConfigurations.nixos-pc = inputs.nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix
        ./hyprland.nix
        ./global.nix
        ./neovim.nix
        ./hardware-configuration.nix
      ];
    };
  };
}
