{ ... }:

{
  flake.modules.nixos.mediaControls =
    { pkgs, ... }:
    {
      services.udev.packages = [ pkgs.swayosd ];
    };

  flake.modules.homeManager.mediaControls =
    { pkgs, ... }:

    {
      home.packages = with pkgs; [
        pamixer
        playerctl
      ];

      services.swayosd = {
        enable = true;
      };

      myHyprland.binds = [
        {
          key = "XF86AudioMute";
          dsp = "exec_cmd";
          arg = "swayosd-client --output-volume mute-toggle";
          flags.locked = true;
        }
        {
          key = "XF86AudioPlay";
          dsp = "exec_cmd";
          arg = "playerctl play-pause";
          flags.locked = true;
        }
        {
          key = "XF86AudioStop";
          dsp = "exec_cmd";
          arg = "playerctl stop";
          flags.locked = true;
        }
        {
          key = "XF86AudioPrev";
          dsp = "exec_cmd";
          arg = "playerctl previous";
          flags.locked = true;
        }
        {
          key = "XF86AudioNext";
          dsp = "exec_cmd";
          arg = "playerctl next";
          flags.locked = true;
        }
        {
          key = "CTRL + left";
          dsp = "exec_cmd";
          arg = "playerctl previous";
          flags.locked = true;
        }
        {
          key = "CTRL + right";
          dsp = "exec_cmd";
          arg = "playerctl next";
          flags.locked = true;
        }
        {
          key = "XF86AudioRaiseVolume";
          dsp = "exec_cmd";
          arg = "pamixer --unmute; swayosd-client --output-volume raise";
          flags = {
            locked = true;
            repeating = true;
          };
        }
        {
          key = "XF86MonBrightnessUp";
          dsp = "exec_cmd";
          arg = "swayosd-client --brightness raise";
          flags = {
            locked = true;
            repeating = true;
          };
        }
        {
          key = "XF86MonBrightnessDown";
          dsp = "exec_cmd";
          arg = "swayosd-client --brightness lower";
          flags = {
            locked = true;
            repeating = true;
          };
        }
        {
          key = "XF86AudioLowerVolume";
          dsp = "exec_cmd";
          arg = "pamixer --unmute; swayosd-client --output-volume lower";
          flags = {
            locked = true;
            repeating = true;
          };
        }
      ];

      wayland.windowManager.hyprland.settings.layer_rule = [
        {
          match.namespace = "swayosd";
          blur = true;
          ignore_alpha = 0;
        }
      ];
    };
}
