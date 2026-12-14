{ config, pkgs, ... }:

{
  imports = [ 
  ./dotfiles/hyprland.nix
  ./dotfiles/shell.nix
  ./dotfiles/desktop.nix
  ./dotfiles/neovim.nix
  ./modules/ghostty.nix
  ];

  home.packages = with pkgs; [
    rustc
    cargo
    clippy
    rustfmt
    rust-analyzer
    rustPlatform.rustLibSrc
    gcc
    tree-sitter
    jq

    python3
    pyright
    ruff

    # Waybar dependencies for Mechabar
    bluez
    brightnessctl
    fzf
    libnotify
    networkmanager
    nerd-fonts.fira-code

    rofi
    matugen
];

xdg.configFile."waybar".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos-config/home/modules/waybar";

xdg.configFile."matugen" = {
  source = ./dotfiles/matugen;
  recursive = true;
};

  home.username = "andrew";
  home.homeDirectory = "/home/andrew";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

}
