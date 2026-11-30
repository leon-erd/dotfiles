{ ... }:

{
  flake.modules.homeManager.hypridle =
    { ... }:
    let
      # hyprlockCmd = "pgrep hyprlock || hyprlock";
      # hyprlockCmd = "pgrep hyprlock || ${./hyprlock_with_apps/hyprlock.sh}";
      hyprlockCmd = "caelestia shell lock lock";
      dpmsCmd = action: "hyprctl dispatch 'hl.dsp.dpms({ action = \"${action}\" })'";
    in
    {
      services.hypridle = {
        enable = true;
        settings = {
          general = {
            lock_cmd = hyprlockCmd;
            before_sleep_cmd = hyprlockCmd;
            after_sleep_cmd = dpmsCmd "on";
          };
          listener = [
            {
              timeout = 300;
              on-timeout = hyprlockCmd;
            }
            {
              timeout = 600;
              on-timeout = dpmsCmd "off";
              on-resume = dpmsCmd "on";
            }
          ];
        };
      };
    };
}
