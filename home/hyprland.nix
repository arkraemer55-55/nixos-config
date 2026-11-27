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
      hl.bind("SUPER + B", hl.dsp.exec_cmd("chromium"))

      hl.bind("ALT + Return", hl.dsp.exec_cmd("ghostty"))
      hl.bind("ALT + Q", hl.dsp.exec_cmd("ghostty"))
      hl.bind("ALT + Space", hl.dsp.exec_cmd("rofi -show drun"))
      hl.bind("ALT + W", hl.dsp.window.close())

      hl.exec_cmd("waybar")
      hl.exec_cmd("swaybg -i /home/andrew/Pictures/wallpaper.png -m fill")

     hl.monitor({
  output  = "Virtual-1",
  mode = "1920x1080@60",
  position = "0x0",
  scale = 1,
})
    '';
  };
}
