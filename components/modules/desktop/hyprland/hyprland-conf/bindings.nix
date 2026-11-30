{ ... }:

{
  flake.modules.homeManager.hyprlandBindings =
    { lib, ... }:

    let
      directions = [
        "left"
        "right"
        "up"
        "down"
      ];
    in
    {
      myHyprland.binds = [
        # GENERAL
        {
          key = "ALT + F4";
          dsp = "window.close";
        }
        {
          key = "SUPER + F";
          dsp = "window.float";
        }
        {
          key = "SUPER + G";
          dsp = "group.toggle";
        }
        {
          key = "SUPER + M";
          dsp = "window.fullscreen";
        }
        {
          key = "SUPER + E";
          dsp = "exec_cmd";
          arg = "dolphin";
        }
        {
          key = "CTRL + ALT + T";
          dsp = "exec_cmd";
          arg = "wezterm";
        }

        # SPECIAL KEYS
        {
          key = "XF86Calculator";
          dsp = "exec_cmd";
          arg = "qalculate-qt";
        }

        # WINDOWS
        {
          key = "SUPER + RETURN";
          dsp = "layout";
          arg = "swapwithmaster";
        }
        {
          key = "SUPER + SHIFT + RETURN";
          dsp = "layout";
          arg = "addmaster";
        }
        {
          key = "SUPER + SHIFT + CTRL + RETURN";
          dsp = "layout";
          arg = "removemaster";
        }
        {
          key = "ALT + Tab";
          dsp = "layout";
          arg = "cyclenext";
        }
        {
          key = "ALT + CTRL + Tab";
          dsp = "group.next";
        }
        # Move/resize windows with mainMod + LMB/RMB and dragging
        {
          key = "SUPER + mouse:272";
          dsp = "window.drag";
          flags.mouse = true;
        }
        {
          key = "SUPER + mouse:273";
          dsp = "window.resize";
          flags.mouse = true;
        }
        {
          key = "SUPER + left";
          dsp = "window.resize";
          arg = {
            x = -30;
            y = 0;
            relative = true;
          };
          flags.repeating = true;
        }
        {
          key = "SUPER + right";
          dsp = "window.resize";
          arg = {
            x = 30;
            y = 0;
            relative = true;
          };
          flags.repeating = true;
        }
        {
          key = "SUPER + up";
          dsp = "window.resize";
          arg = {
            x = 0;
            y = -30;
            relative = true;
          };
          flags.repeating = true;
        }
        {
          key = "SUPER + down";
          dsp = "window.resize";
          arg = {
            x = 0;
            y = 30;
            relative = true;
          };
          flags.repeating = true;
        }

        # WORKSPACES
        {
          key = "SUPER + Tab";
          dsp = "focus";
          arg.workspace = "previous_per_monitor";
        }
        # Scroll through existing workspaces with mainMod + scroll
        {
          key = "SUPER + mouse_down";
          dsp = "focus";
          arg.workspace = "e+1";
        }
        {
          key = "SUPER + mouse_up";
          dsp = "focus";
          arg.workspace = "e-1";
        }
      ]
      # Move windows/groups and the current workspace in a direction
      ++ lib.concatMap (direction: [
        {
          key = "SUPER + SHIFT + ${direction}";
          dsp = "window.move";
          arg = {
            inherit direction;
            group_aware = true;
          };
        }
        {
          key = "SUPER + CTRL + ${direction}";
          dsp = "workspace.move";
          arg.monitor = direction;
        }
      ]) directions
      # Switch workspaces with mainMod + [0-9], move the active window silently with mainMod + SHIFT + [0-9]
      ++ lib.concatMap (workspace: [
        {
          key = "SUPER + ${toString (lib.mod workspace 10)}";
          dsp = "focus";
          arg = { inherit workspace; };
        }
        {
          key = "SUPER + SHIFT + ${toString (lib.mod workspace 10)}";
          dsp = "window.move";
          arg = {
            inherit workspace;
            follow = false;
          };
        }
      ]) (lib.range 1 10);

      # Cycle workspaces with mainMod + Tab
      wayland.windowManager.hyprland.settings.config.binds.allow_workspace_cycles = true;
    };
}
