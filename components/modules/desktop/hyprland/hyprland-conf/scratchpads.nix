{ ... }:

{
  flake.modules.homeManager.hyprlandScratchpads =
    { lib, pkgs, ... }:

    let
      wezterm = lib.getExe pkgs.wezterm;
    in
    {
      myHyprland.onCreatedEmpty = {
        "special:btop" = {
          cmd = "${wezterm} -e btop";
          rules.fullscreen = true;
        };
        "special:htop" = {
          cmd = "${wezterm} -e htop";
          rules = {
            float = true;
            size = "monitor_w monitor_h*0.35";
            move = "0 monitor_h*0.65";
          };
        };
        "special:spotify" = {
          cmd = "spotify";
          rules.fullscreen = true;
        };
        "special:terminal" = {
          cmd = wezterm;
          rules.fullscreen = true;
        };
      };

      myHyprland.binds = [
        {
          key = "SUPER + B";
          dsp = "workspace.toggle_special";
          arg = "btop";
        }
        {
          key = "SUPER + H";
          dsp = "workspace.toggle_special";
          arg = "htop";
        }
        {
          key = "SUPER + S";
          dsp = "workspace.toggle_special";
          arg = "spotify";
        }
        {
          key = "SUPER + T";
          dsp = "workspace.toggle_special";
          arg = "terminal";
        }
      ];

      wayland.windowManager.hyprland.settings = {
        workspace_rule = [
          {
            workspace = "special:htop";
            no_border = true;
          }
        ];
        animation = [
          {
            leaf = "specialWorkspace";
            enabled = true;
            speed = 5;
            bezier = "default";
            style = "slidefadevert";
          }
        ];
      };
    };
}
