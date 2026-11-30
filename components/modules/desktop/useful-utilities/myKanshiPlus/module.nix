{ ... }:

{
  flake.modules.homeManager.myKanshiPlusModule =
    {
      config,
      lib,
      pkgs,
      ...
    }:

    let
      myKanshiPlus = pkgs.writers.writePython3Bin "myKanshiPlus" {
        libraries = [ ];
        flakeIgnore = [ "E501" ];
      } ./script.py;

      cfg = config.programs.myKanshiPlus;
      inherit (lib.types)
        anything
        attrsOf
        enum
        float
        int
        nullOr
        oneOf
        submodule
        str
        ;
      inherit (lib.options) mkEnableOption mkOption;
      inherit (lib.modules) mkIf;

      monitor = submodule {
        options = {
          resolution = mkOption {
            type = str;
            default = "preferred";
            example = "1920x1080";
            description = "resolution of the monitor or preferred for preferred resolution of the monitor";
          };
          position = mkOption {
            type = str;
            default = "0x0";
            example = "auto";
            description = "either <x_coord>x<y_coord> (from top-left corner) or auto (next to the previous monitor)";
          };
          scale = mkOption {
            type = oneOf [
              int
              float
              (enum [ "auto" ])
            ];
            default = 1;
            example = "auto";
            description = "scale the monitor or let hyprland decide with auto";
          };
          mirror = mkOption {
            type = nullOr str;
            default = null;
            example = "LG Display 0x0637";
            description = "description of the monitor to mirror";
          };
          transform = mkOption {
            type = nullOr int;
            default = null;
            example = 2;
            description = "see https://wiki.hypr.land/configuring/core/monitors/positioning/#rotation";
          };
        };
      };

      profile = submodule {
        options = {
          monitors = mkOption {
            type = attrsOf monitor;
            default = { };
            example = {
              "Dell Inc. DELL P2412H TTMDG2AQ15EU" = { };
              "LG Electronics E2210      205NDMT1D051" = {
                resolution = "1680x1050";
                position = "1920x0";
              };
            };
            description = "Attribute set of monitor configurations. The keys are the monitor descriptions and the values are attribute sets of the monitor configuration.";
          };
          workspaces = mkOption {
            type = attrsOf (attrsOf anything);
            default = { };
            example = {
              "5" = {
                monitor = "desc:Acer Technologies CB271HU T85EE0018511";
                default = true;
              };
              "name:test" = {
                no_rounding = true;
                no_border = true;
              };
            };
            description = "Attribute set of workspace configurations. The keys are the workspace identifiers and the values are the workspace rules to apply to the workspace, see https://wiki.hypr.land/configuring/core/rules/workspace-rules/";
          };
        };
      };
    in

    {
      options.programs.myKanshiPlus = {
        enable = mkEnableOption "myKanshiPlus";
        profiles = mkOption {
          description = "Attribute set of monitor profiles";
          type = attrsOf profile;
          default = { };
        };
      };

      config = mkIf cfg.enable {
        home.packages = [ myKanshiPlus ];

        xdg.configFile."myKanshiPlus/config.json".text = builtins.toJSON cfg.profiles;

        systemd.user.services.myKanshiPlus = {
          Unit = {
            Description = "Dynamic display configuration";
            After = [ config.wayland.systemd.target ];
            PartOf = [ config.wayland.systemd.target ];
            Requires = [ config.wayland.systemd.target ];
          };
          Service = {
            ExecStart = "${lib.getExe myKanshiPlus}";
            Restart = "always";
            RestartSec = 10;
            Environment = "PYTHONUNBUFFERED=1"; # print statements will go to journalctl immediately
          };
          Install = {
            WantedBy = [ config.wayland.systemd.target ];
          };
        };

        wayland.windowManager.hyprland.extraConfig = ''
          require("monitors")
          require("workspaces")
        '';

        # require() fails for missing files
        home.activation.myKanshiPlus = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
          run [ -f ~/.config/hypr/monitors.lua ] || touch ~/.config/hypr/monitors.lua
          run [ -f ~/.config/hypr/workspaces.lua ] || touch ~/.config/hypr/workspaces.lua
        '';
      };

    };
}
