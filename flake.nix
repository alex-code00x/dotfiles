{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";
  };

  outputs = inputs: {
    nixosConfigurations.nixos-pc = inputs.nixpkgs.lib.nixosSystem {
      modules = [
        ./nixos/configuration.nix
        ./nixos/hyprland.nix
        ./nixos/global.nix
        ./nixos/neovim.nix
        ./nixos/distrobox.nix
        ./nixos/hardware-configuration.nix
      ];
    };
  };
}
