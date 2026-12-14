{ config, pkgs, ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;

    extraConfig = ''
      hl.bind("SUPER + Return", hl.dsp.exec_cmd("ghostty"))
      hl.bind("SUPER + Q", hl.dsp.exec_cmd("ghostty"))
      hl.bind("SUPER + Space", hl.dsp.exec_cmd("rofi -show drun"))
      hl.bind("SUPER + W", hl.dsp.window.close())
      hl.bind("SUPER + M", hl.dsp.exit())
      hl.bind("SUPER + B", hl.dsp.exec_cmd("chromium"))
      hl.bind("SUPER + T", hl.dsp.exec_cmd("/home/andrew/nixos-config/home/dotfiles/scripts/wallpaper-picker.sh"))
      hl.bind("SUPER + F", hl.dsp.window.fullscreen())
      hl.bind("SUPER + ALT + K", hl.dsp.exec_cmd("/home/andrew/nixos-config/home/dotfiles/scripts/rofi-keybinds.sh"))

      hl.bind("SUPER + h", hl.dsp.focus({ direction = "left" }))
      hl.bind("SUPER + j", hl.dsp.focus({ direction = "down" }))
      hl.bind("SUPER + k", hl.dsp.focus({ direction = "up" }))
      hl.bind("SUPER + l", hl.dsp.focus({ direction = "right" }))

      hl.bind("SUPER + SHIFT + h", hl.dsp.window.move({ direction = "left" }))
      hl.bind("SUPER + SHIFT + j", hl.dsp.window.move({ direction = "down" }))
      hl.bind("SUPER + SHIFT + k", hl.dsp.window.move({ direction = "up" }))
      hl.bind("SUPER + SHIFT + l", hl.dsp.window.move({ direction = "right" }))
      
      hl.exec_cmd("sh -c 'W=$(cat ~/.cache/last_wallpaper 2>/dev/null); [ -n \"$W\" ] || W=$HOME/nixos-config/home/wallpaper/wallpaper.png; exec swaybg -i \"$W\" -m fill'")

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
        output = "Virtual-1",
        mode = "1920x1080@60",
        position = "0x0",
        scale = 1,
      })

      hl.config({
          animations = {
              enabled = false,
          },
})
      local ok, borders = pcall(dofile, os.getenv("HOME") .. "/.cache/matugen/hyprland-colors.lua")
if ok and type(borders) == "table" then
  hl.config({
    general = {
      border_size = 2,
      col = {
        active_border = borders.active_border,
        inactive_border = borders.inactive_border,
      },
    },
  })
end
    '';
  };
}
