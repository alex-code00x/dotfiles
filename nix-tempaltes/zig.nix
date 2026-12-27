{
  description = "Zig development environment with selectable Zig/ZLS versions and mold";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    zig-overlay = {
      url = "github:mitchellh/zig-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zls-overlay = {
      url = "github:omega-800/zls-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = inputs.nixpkgs.lib.genAttrs supportedSystems;

      zigVersion = "0.17.1";
      zlsVersion = "0.17.0";
    in
    {
      devShells = forAllSystems (
        system:
        let
          pkgs = inputs.nixpkgs.legacyPackages.${system};
          mkShellWithMold = pkgs.mkShell.override {
            stdenv = pkgs.stdenvAdapters.useMoldLinker pkgs.stdenv;
          };

          zigPkg = inputs.zig-overlay.packages.${system}.${zigVersion};
          zlsPkg = inputs.zls-overlay.packages.${system}.${zlsVersion};
        in
        {
          default = mkShellWithMold {
            packages = with pkgs; [
              zigPkg
              zlsPkg
              mold
              lldb
              gdb
              pkg-config
              meson
              ninja
            ];

            shellHook = ''
              export ZIG_GLOBAL_CACHE_DIR="$HOME/.cache/zig"
              export LDFLAGS="-fuse-ld=mold"
            '';
          };
        }
      );
    };
}
