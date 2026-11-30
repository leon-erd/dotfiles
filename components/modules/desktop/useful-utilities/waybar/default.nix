{ self, ... }:

{
  flake.modules.homeManager.waybar =
    { pkgs, ... }:

    {
      imports = with self.modules.homeManager; [
        waybarModules
        waybarSettings
      ];

      home.packages = with pkgs; [
        pavucontrol
        pywal
      ];

      programs.waybar = {
        enable = true;
        package = (
          pkgs.waybar.override {
            withMediaPlayer = true;
          }
        );
        style = ./style.css;
      };

      myHyprland.binds = [
        {
          key = "CTRL + ALT + B";
          dsp = "exec_cmd";
          arg = "${./launch_waybar.sh}";
        }
        {
          key = "CTRL + ALT + W";
          dsp = "exec_cmd";
          arg = "${./launch_waybar.sh}";
        }
      ];
      myHyprland.autostart = [ "sleep 2 && ${./launch_waybar.sh}" ];
      wayland.windowManager.hyprland.settings.layer_rule = [
        {
          match.namespace = "waybar";
          blur = true;
          blur_popups = true;
          ignore_alpha = 0.1;
        }
      ];
    };
}
