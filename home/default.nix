{ config, pkgs, ... }:

{
  imports = [ ./hyprland.nix ./shell.nix ./desktop.nix ./neovim.nix];

  home.packages = with pkgs; [
    rustc
    cargo
    clippy
    rustfmt
    rust-analyzer
    rustPlatform.rustLibSrc
    gcc
    tree-sitter

    python3
    pyright
    ruff
];

  home.username = "andrew";
  home.homeDirectory = "/home/andrew";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

}
