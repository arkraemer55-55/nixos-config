{ config, pkgs, ... }:

{
  programs.fish = {
    enable = true;
    shellAbbrs = {
      nrs = "cd ~/nixos-config && git add . && sudo nixos-rebuild switch --flake ~/nixos-config#nixos-lab";
    };
  };

 programs.git = {
     enable = true;
     settings = {
       user = {
  	 name = "Andrew Kraemer";
	 email = "your-email@example.com";
       };
       credential.helper = "store";
     };
   };

  programs.starship = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.tmux = {
    enable = true;
    mouse = true;
  };

  xdg.configFile."ghostty/config".text = ''
    font-family = JetBrainsMono Nerd Font
    font-size = 12
  '';
}
