{ ... }:

{
  flake.modules.homeManager.bluemanApplet =
    { ... }:

    {
      services.blueman-applet.enable = true;

      myHyprland.autostart = [
        "sleep 10 && systemctl --user restart blueman-applet.service"
      ];
    };
}
