{ ... }:

{
  flake.modules.homeManager.hyprDynamicCursors =
    { pkgs, lib, ... }:

    let
      inherit (pkgs.hyprlandPlugins) hypr-dynamic-cursors;
    in
    {
      wayland.windowManager.hyprland = {
        plugins = [
          hypr-dynamic-cursors
        ];
        settings = {
          config.plugin.dynamic_cursors = {
            mode = "tilt";
          };
          permission = [
            {
              binary = lib.escapeRegex "${hypr-dynamic-cursors}/lib/libhypr-dynamic-cursors.so";
              type = "plugin";
              mode = "allow";
            }
          ];
        };
      };
    };
}
