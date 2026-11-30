{ ... }:

{
  flake.modules.homeManager.cliphist =
    { pkgs, lib, ... }:

    {
      home.packages = with pkgs; [
        wl-clipboard
      ];

      services.cliphist.enable = true;

      myHyprland.binds = [
        # { key = "SUPER + V"; dsp = "exec_cmd"; arg = "cliphist list | ${lib.getExe pkgs.rofi-wayland} -dmenu -theme ${./spotlight-dark.rasi} | cliphist decode | ${pkgs.wl-clipboard}/bin/wl-copy && ${lib.getExe pkgs.wtype} -M ctrl v -m ctrl"; }
        {
          key = "SUPER + V";
          dsp = "exec_cmd";
          arg = "${lib.getExe pkgs.wezterm} -e ${pkgs.cliphist}/bin/cliphist-fzf && ${lib.getExe pkgs.wtype} -M ctrl v -m ctrl";
          rules = {
            float = true;
            size = "monitor_w*0.6 monitor_h*0.6";
            center = true;
            animation = "slide";
            dim_around = true;
          };
        }
      ];
    };
}
