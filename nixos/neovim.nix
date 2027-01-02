{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    neovim
    nixd
    nixfmt
    stylua
    lua-language-server
    shfmt
    fd
    ripgrep
    wl-clipboard-rs
  ];
}
