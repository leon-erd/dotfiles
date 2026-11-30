{ ... }:

{
  flake.modules.homeManager.hyprlandInput =
    { config, ... }:

    {
      wayland.windowManager.hyprland.settings = {
        config = {
          input = {
            kb_layout = config.myUserConfig.kblayout;
            kb_options = "ctrl:nocaps"; # remap Caps lock to Ctrl (https://wiki.hypr.land/configuring/core/binds/#xkb-options)
            numlock_by_default = true;
            touchpad = {
              natural_scroll = true;
              drag_lock = true;
            };
          };
          cursor = {
            no_hardware_cursors = 1;
          };
          gestures = {
            workspace_swipe_forever = true;
            workspace_swipe_touch = true;
          };
        };

        device = {
          name = "cust0000:00-04f3:2a4a-stylus";
          output = "eDP-1";
        };

        gesture = [
          {
            fingers = 3;
            direction = "horizontal";
            action = "workspace";
          }
          {
            fingers = 3;
            direction = "vertical";
            scale = 1.5;
            action = "fullscreen";
          }
          {
            fingers = 4;
            direction = "swipe";
            action = "resize";
          }
        ];
      };
    };
}
