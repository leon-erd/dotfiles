{ ... }:

{
  flake.modules.homeManager.hyprlandWorkspacerules =
    { ... }:

    {
      myHyprland.onCreatedEmpty = {
        "2".cmd = "dolphin";
        "5".cmd = "firefox";
      };
    };
}
