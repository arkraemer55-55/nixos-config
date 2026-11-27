{ config, pkgs, ... }:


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
          path = "/home/andrew/Pictures/wallpaper.png";
        }
      ];
    };
  };
  programs.waybar = {
    enable = true;
    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 30;
        modules-left = [ "hyprland/workspaces" ];
        modules-center = [ "clock" ];
        modules-right = [ "cpu" "memory" "network" ];
      };
    };
    style = ''
      * {
        font-family: "JetBrainsMono Nerd Font";
        font-size: 13px;
      }
      window#waybar {
        background: rgba(24, 24, 37, 0.9);
        color: #cdd6f4;
        border-bottom: 2px solid #89b4fa;
      }
      #workspaces button {
        padding: 0 8px;
        color: #cdd6f4;
      }
      #workspaces button.active {
        color: #1e1e2e;
        background: #89b4fa;
      }
      #clock, #cpu, #memory, #network {
        padding: 0 10px;
      }
    '';
  };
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
      ExecStart = "${pkgs.swaybg}/bin/swaybg -i /home/andrew/Pictures/wallpaper.png -m fill";
      Restart = "on-failure";
    };
    Install = {
      WantedBy = [ "hyprland-session.target" ];
    };
  };
}
