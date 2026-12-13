{config, pkgs, ... }:


{
home.packages = with pkgs; [
  swaybg
 ];

services.hyprpaper = {
    enable = false;
    settings = {
      splash = false;
      wallpaper = [
        {
          monitor = "Virtual-1";
          path = "/home/andrew/nixos-config/home/wallpaper/wallpaper.png";
        }
      ];
    };
  };
  programs.waybar = {
    enable = true;
  };
  xdg.configFile."rofi/config.rasi".text = ''
  @theme "/run/current-system/sw/share/rofi/themes/transparent.rasi"
  @import "~/.cache/matugen/rofi-colors.rasi"

  * {
      background-color: transparent;
      text-color:       @fg;
  }

  window {
      background-color: @bg;
      border:           2px solid;
      border-color:     @border-col;
      border-radius:    12px;
      padding:          16px;
  }

  inputbar {
      background-color: @bg-alt;
      text-color:       @fg;
      border-radius:    8px;
      padding:          8px 12px;
      margin:           0px 0px 10px 0px;
      children:         [ prompt, entry ];
  }

  prompt {
      text-color:       @primary;
      padding:          0px 8px 0px 0px;
  }

  entry {
      text-color:        @fg;
      placeholder:       "Search...";
      placeholder-color: @fg-muted;
  }

  listview {
      lines:            8;
      columns:          1;
      scrollbar:        false;
  }

  element {
      padding:          8px 12px;
      border-radius:    8px;
  }

  element normal.normal,
  element alternate.normal {
      background-color: transparent;
      text-color:       @fg;
  }

  element selected.normal {
      background-color: @primary;
      text-color:       @on-primary;
  }
'';
systemd.user.services.waybar = {
    Unit = {
      Description = "Waybar status bar";
      After = [ "hyprland-session.target" ];
      PartOf = [ "hyprland-session.target" ];
    };
    Service = {
      ExecStart = "${pkgs.waybar}/bin/waybar";
      Restart = "on-failure";
    };
    Install = {
      WantedBy = [ "hyprland-session.target" ];
    };
  };

  systemd.user.services.swaybg = {
    Unit = {
      Description = "swaybg wallpaper daemon";
      After = [ "hyprland-session.target" ];
      PartOf = [ "hyprland-session.target" ];
    };
    Service = {
      ExecStart = "${pkgs.swaybg}/bin/swaybg -i /home/andrew/nixos-config/home/wallpaper/wallpaper.png -m fill";
      Restart = "on-failure";
    };
    Install = {
      WantedBy = [ "hyprland-session.target" ];
    };
  };
}
