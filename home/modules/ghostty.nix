{pkgs, ...}:

{
    programs.ghostty = {
        enable = true;
        settings = {
            theme = "matugen";
            font-size = 12;
            background-opacity = 1;
            window-decoration = false;
            window-padding-x = 8;
            window-padding-y = 8;
            confirm-close-surface = false;
        };
    };

    home.activation.ensureGhosttyThemesDir = {
        after = [ "writeBoundary" ];
        before = [ ];
        data = ''
        mkdir -p "$HOME/.config/ghostty/themes"
        '';
        };
        }
