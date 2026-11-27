{ config, pkgs, ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;

    settings = { };

    extraConfig = ''
      hl.bind("SUPER + Return", hl.dsp.exec_cmd("ghostty"))
      hl.bind("SUPER + Q", hl.dsp.exec_cmd("ghostty"))
      hl.bind("SUPER + Space", hl.dsp.exec_cmd("rofi -show drun"))
      hl.bind("SUPER + W", hl.dsp.window.close())
      hl.bind("SUPER + M", hl.dsp.exit())

      hl.bind("ALT + Return", hl.dsp.exec_cmd("ghostty"))
      hl.bind("ALT + Q", hl.dsp.exec_cmd("ghostty"))
      hl.bind("ALT + Space", hl.dsp.exec_cmd("rofi -show drun"))
      hl.bind("ALT + W", hl.dsp.window.close())

    '';
  };
}
