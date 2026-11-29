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
