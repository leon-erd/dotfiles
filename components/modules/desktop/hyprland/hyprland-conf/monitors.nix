{ ... }:

{
  flake.modules.homeManager.hyprlandMonitors =
    { ... }:

    {
      wayland.windowManager.hyprland.settings = {
        # Fallback rule
        monitor = {
          output = "";
          mode = "preferred";
          position = "auto";
          scale = 1;
        };
      };
    };
}
