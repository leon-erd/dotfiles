{ ... }:

{
  flake.modules.homeManager.swaync =
    { pkgs, ... }:

    {
      home.packages = [
        pkgs.swaynotificationcenter
      ];

      myHyprland.binds = [
        {
          key = "SUPER + N";
          dsp = "exec_cmd";
          arg = "swaync-client -t -sw";
        }
      ];
      myHyprland.autostart = [ "swaync" ];
      wayland.windowManager.hyprland.settings.layer_rule = [
        {
          match.namespace = "swaync-control-center";
          blur = true;
          ignore_alpha = 0;
          animation = "popin 90%";
        }
        {
          match.namespace = "swaync-notification-window";
          blur = true;
          ignore_alpha = 0;
          animation = "popin";
        }
      ];

      xdg.configFile."swaync" = {
        source = ./configs;
        recursive = true;
      };
    };
}
