{ config, pkgs, ... }:

{
  imports = [ ./hyprland.nix ./shell.nix ];

  home.username = "andrew";
  home.homeDirectory = "/home/andrew";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

}
