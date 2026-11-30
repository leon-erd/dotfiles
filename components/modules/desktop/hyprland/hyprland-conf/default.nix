{ self, ... }:

{
  flake.modules.homeManager.hyprlandConfigDefault =
    { ... }:

    {
      imports = with self.modules.homeManager; [
        hyprlandBindings
        hyprlandExecOnce
        hyprlandGraphics
        hyprlandInput
        hyprlandLayouts
        hyprlandMisc
        hyprlandMonitors
        hyprlandOptions
        hyprlandScratchpads
        hyprlandWindowrules
        hyprlandWorkspacerules
      ];

      wayland.windowManager.hyprland = {
        enable = true;
        configType = "lua";
        systemd.enable = false;
        systemd.variables = [ "--all" ];
        package = null;
        portalPackage = null;
      };
    };
}
