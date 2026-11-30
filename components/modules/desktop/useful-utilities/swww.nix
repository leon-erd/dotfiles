{ self, ... }:

{
  flake.modules.homeManager.swww =
    { pkgs, config, ... }:

    {
      home.packages = [ pkgs.swww ];
      myHyprland.binds = [
        {
          key = "CTRL + ALT + W";
          dsp = "exec_cmd";
          arg = "${
            self.packages.${pkgs.stdenv.hostPlatform.system}.selectWallpaperImage
          } ${config.myUserConfig.wallpaperFolder} && ${
            self.packages.${pkgs.stdenv.hostPlatform.system}.updateWallpaperSwww
          } --fallback ${../../../wallpaper/fallback.jpg}";
        }
      ];
      myHyprland.autostart = [
        "sleep 1 && swww-daemon"
        "sleep 2 && ${
          self.packages.${pkgs.stdenv.hostPlatform.system}.updateWallpaperSwww
        } --fallback ${../../../wallpaper/fallback.jpg}"
      ];
    };
}
