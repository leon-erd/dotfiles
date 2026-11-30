{ ... }:

{
  flake.modules.homeManager.screenshot =
    { pkgs, lib, ... }:

    {
      myHyprland.binds = [
        {
          key = "CTRL + ALT + S";
          dsp = "exec_cmd";
          arg = "${pkgs.wl-clipboard}/bin/wl-paste | ${lib.getExe pkgs.swappy} -f -";
        }
        {
          key = "Print";
          dsp = "exec_cmd";
          arg = "${lib.getExe pkgs.grimblast} --notify --freeze copy area";
        }
      ];
      wayland.windowManager.hyprland.settings = {
        layer_rule = [
          {
            match.namespace = "hyprpicker";
            no_anim = true;
          }
          {
            match.namespace = "selection";
            no_anim = true;
          }
        ];
        permission = [
          {
            binary = lib.escapeRegex (lib.getExe pkgs.grim);
            type = "screencopy";
            mode = "allow";
          }
          # required for freezing the screen when selecting area
          {
            binary = lib.escapeRegex (lib.getExe pkgs.hyprpicker);
            type = "screencopy";
            mode = "allow";
          }
        ];
      };
    };
}
