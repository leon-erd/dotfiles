{ self, ... }:

{
  flake.modules.homeManager.hyprlandExecOnce =
    { pkgs, ... }:

    {
      # Execute at launch
      myHyprland.autostart = with self.packages.${pkgs.stdenv.hostPlatform.system}; [
        "sleep 5 && ${hibernateOnLowBattery}"
        "sleep 5 && ${restartFailedSystemdUserServices}"
      ];
    };
}
