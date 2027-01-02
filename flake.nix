{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";
  };

  outputs = inputs: {
    nixosConfigurations.nixos = inputs.nixpkgs.lib.nixosSystem {
      modules = [
        ./nixos/configuration.nix
        ./nixos/neovim.nix
        ./nixos/global.nix
        ./nixos/niri-wm.nix
        ./nixos/hardware-configuration.nix
      ];
    };
  };
}
