{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    neovim
    wl-clipboard
    nixfmt
    nixd
    stylua
    lua-language-server
    curl
    nixd
    fd
    ripgrep
    shfmt
    codex
  ];
}
