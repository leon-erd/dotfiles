{ ... }:

{
  flake.modules.homeManager.hyprlandLayouts =
    { ... }:

    {
      wayland.windowManager.hyprland.settings.config = {
        dwindle = {
          # See https://wiki.hypr.land/configuring/layouts/dwindle-layout/ for more
          preserve_split = true; # you probably want this
          force_split = 2;
        };
      };
    };
}
