{ ... }:

{
  flake.modules.homeManager.hyprlandWindowrules =
    { ... }:

    {
      wayland.windowManager.hyprland.settings.window_rule = [
        {
          match.class = "^(org.kde.polkit-kde-authentication-agent-1)$";
          float = true;
        }

        {
          match.class = "^(code)$";
          tag = "+vscode";
        }
        {
          match.class = "^(codium)$";
          tag = "+vscode";
        }
        {
          match.tag = "vscode";
          opacity = "0.85";
          workspace = "1";
        }
        {
          match = {
            tag = "vscode";
            title = ".*\\.pdf.*";
          };
          opacity = "1.00";
        }

        {
          match.class = "^(firefox)$";
          workspace = "5";
        }

        {
          match.class = "^(discord)$";
          tag = "+social";
        }
        {
          match.class = "^(org.telegram.desktop)$";
          tag = "+social";
        }
        {
          match.class = "^(signal)$";
          tag = "+social";
        }
        {
          match.class = "^(Slack)$";
          tag = "+social";
        }
        {
          match.class = "^(thunderbird)$";
          tag = "+social";
        }
        {
          match.class = "^(wasistlos)$";
          tag = "+social";
        }
        {
          match.tag = "social";
          workspace = "9";
        }

        # KDE CONNECT Presentation Mode
        {
          match.class = "^(org.kde.kdeconnect.daemon)$";
          no_blur = true;
          border_size = 0;
          no_shadow = true;
          no_anim = true;
          no_focus = true;
          suppress_event = "fullscreen";
          float = true;
          move = "0 0";
          size = "monitor_w monitor_h";
        }
      ];
    };
}
