{ ... }:

{
  # Binds and autostart commands contain Lua code (dispatcher calls, event handlers), which
  # wayland.windowManager.hyprland.settings can only express via mkLuaInline. These options
  # describe them as plain data and render them into the settings.
  flake.modules.homeManager.hyprlandOptions =
    { config, lib, ... }:

    let
      cfg = config.myHyprland;
      toLua = lib.generators.toLua { };
      inherit (lib.generators) mkLuaInline;
      inherit (lib.types)
        anything
        attrsOf
        listOf
        nullOr
        str
        submodule
        ;
      inherit (lib.options) mkOption;

      rules = mkOption {
        type = attrsOf anything;
        default = { };
        example = {
          float = true;
          size = "monitor_w*0.6 monitor_h*0.6";
        };
        description = "Window rules applied to the spawned window (exec_cmd only), see https://wiki.hypr.land/configuring/core/rules/window-rules/";
      };

      # arguments of exec_cmd and the other dispatchers, rules only when set
      luaArgs =
        arg: rules: lib.concatMapStringsSep ", " toLua ([ arg ] ++ lib.optional (rules != { }) rules);

      bind = submodule {
        options = {
          key = mkOption {
            type = str;
            example = "SUPER + E";
            description = "Key combination";
          };
          dsp = mkOption {
            type = str;
            example = "window.move";
            description = "Dispatcher below hl.dsp, see https://wiki.hypr.land/configuring/core/dispatchers/";
          };
          arg = mkOption {
            type = nullOr anything;
            default = null;
            example = {
              direction = "left";
            };
            description = "Argument passed to the dispatcher, omitted if null";
          };
          flags = mkOption {
            type = attrsOf anything;
            default = { };
            example = {
              locked = true;
            };
            description = "Bind flags, see https://wiki.hypr.land/configuring/core/binds/flags/";
          };
          inherit rules;
        };
      };

      exec = submodule {
        options = {
          cmd = mkOption {
            type = str;
            example = "wezterm -e btop";
            description = "Command to execute";
          };
          inherit rules;
        };
      };
    in
    {
      options.myHyprland = {
        binds = mkOption {
          type = listOf bind;
          default = [ ];
          description = "Hyprland binds, rendered as hl.bind(key, hl.dsp.<dsp>(arg), flags)";
        };
        autostart = mkOption {
          type = listOf str;
          default = [ ];
          description = "Commands executed once when Hyprland starts";
        };
        onCreatedEmpty = mkOption {
          type = attrsOf exec;
          default = { };
          example = {
            "special:btop" = {
              cmd = "wezterm -e btop";
              rules.fullscreen = true;
            };
          };
          description = "Commands executed when a workspace is created empty, keyed by the workspace's addressable name (e.g. 2 or special:btop)";
        };
      };

      config.wayland.windowManager.hyprland.settings = {
        bind = map (b: {
          _args = [
            b.key
            (mkLuaInline "hl.dsp.${b.dsp}(${lib.optionalString (b.arg != null) (luaArgs b.arg b.rules)})")
          ]
          ++ lib.optional (b.flags != { }) b.flags;
        }) cfg.binds;

        on =
          lib.optional (cfg.autostart != [ ]) {
            _args = [
              "hyprland.start"
              (mkLuaInline "function()\n${
                lib.concatMapStrings (cmd: "  hl.exec_cmd(${toLua cmd})\n") cfg.autostart
              }end")
            ];
          }
          # replacement for the deprecated on_created_empty workspace rule
          ++ lib.optional (cfg.onCreatedEmpty != { }) {
            _args = [
              "workspace.created"
              (mkLuaInline "function(ws)\n${
                lib.concatMapAttrsStringSep "" (
                  name: e:
                  "  if ws.is_empty and ws.addressable_name == ${toLua name} then hl.exec_cmd(${luaArgs e.cmd e.rules}) end\n"
                ) cfg.onCreatedEmpty
              }end")
            ];
          };
      };
    };
}
