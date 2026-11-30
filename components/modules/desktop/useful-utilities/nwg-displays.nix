{ ... }:

{
  flake.modules.homeManager.nwgDisplays =
    { lib, pkgs, ... }:

    {
      home.packages = with pkgs; [
        nwg-displays
        wlr-randr
      ];

      myHyprland.binds = [
        {
          key = "SUPER + P";
          dsp = "exec_cmd";
          arg = "nwg-displays";
        }
      ];

      wayland.windowManager.hyprland.extraConfig = ''
        require("monitors")
        require("workspaces")
      '';

      # require() fails for missing files
      home.activation.myNwgDisplay = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        run [ -f ~/.config/hypr/monitors.lua ] || touch ~/.config/hypr/monitors.lua
        run [ -f ~/.config/hypr/workspaces.lua ] || touch ~/.config/hypr/workspaces.lua
      '';
    };
}
