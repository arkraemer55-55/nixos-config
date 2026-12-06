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

      hl.exec_cmd("swaybg -i /home/andrew/Pictures/wallpaper.png -m fill")

      hl.bind("SUPER + y", hl.dsp.focus({ workspace = 1 }))
      hl.bind("SUPER + u", hl.dsp.focus({ workspace = 2 }))
      hl.bind("SUPER + i", hl.dsp.focus({ workspace = 3 }))
      hl.bind("SUPER + o", hl.dsp.focus({ workspace = 4 }))
      hl.bind("SUPER + p", hl.dsp.focus({ workspace = 5 }))

      hl.bind("SUPER + SHIFT + Y", hl.dsp.window.move({ workspace = 1 }))
      hl.bind("SUPER + SHIFT + U", hl.dsp.window.move({ workspace = 2 }))
      hl.bind("SUPER + SHIFT + I", hl.dsp.window.move({ workspace = 3 }))
      hl.bind("SUPER + SHIFT + O", hl.dsp.window.move({ workspace = 4 }))
      hl.bind("SUPER + SHIFT + P", hl.dsp.window.move({ workspace = 5 }))

     hl.monitor({
  output  = "Virtual-1",
  mode = "1920x1080@60",
  position = "0x0",
  scale = 1,
})
    '';
  };
}
