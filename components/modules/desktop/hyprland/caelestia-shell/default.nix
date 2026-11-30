{ self, ... }:

{
  flake.modules.homeManager.caelestiaShell =
    {
      inputs,
      lib,
      pkgs,
      config,
      ...
    }:

    let
      system = pkgs.stdenv.hostPlatform.system;
    in

    {
      imports = [ inputs.caelestia-shell.homeManagerModules.default ];

      programs.caelestia = {
        enable = true;
        package = pkgs.caelestia-shell;
        # https://github.com/caelestia-dots/shell/issues/390
        systemd.environment = [ "QT_QPA_PLATFORMTHEME=gtk3" ];
        cli = {
          enable = true;
          settings = {
            theme = {
              enableTerm = false;
              enableHypr = false;
              enableDiscord = false;
              enableSpicetify = false;
              enableFuzzel = false;
              enableBtop = false;
              enableGtk = false;
              enableQt = false;
            };
          };
        };
        settings = {
          appearance = {
            font = {
              headline.family = "NotoMonoNerdFont";
              title.family = "NotoSansNerdFont";
              body.family = "NotoSansNerdFont";
              label.family = "NotoSansNerdFont";
              mono.family = "NotoMonoNerdFont";
            };
            transparency = {
              enabled = true;
              base = 0.75;
              layers = 0.5;
            };
          };
          general = {
            apps = {
              terminal = [ "${lib.getExe pkgs.alacritty}" ];
              explorer = [ "${lib.getExe pkgs.kdePackages.dolphin}" ];
            };
            idle.timeouts = [
              # {
              #   timeout = 180;
              #   idleAction = "lock";
              # }
            ];
          };
          background = {
            desktopClock.enabled = false;
            visualiser = {
              enabled = true;
              blur = true;
            };
          };
          paths = {
            mediaGif = ./gifs/moose.gif;
            sessionGif = ./gifs/lightning.gif;
            wallpaperDir = config.myUserConfig.wallpaperFolder;
          };
          bar = {
            clock.showIcon = false;
            statusIcons = [
              {
                "id" = "lockStatus";
                "enabled" = false;
              }
              {
                "id" = "audio";
                "enabled" = true;
              }
              {
                "id" = "microphone";
                "enabled" = true;
              }
              {
                "id" = "kbLayout";
                "enabled" = false;
              }
              {
                "id" = "network";
                "enabled" = true;
              }
              {
                "id" = "bluetooth";
                "enabled" = true;
              }
              {
                "id" = "battery";
                "enabled" = true;
              }
            ];
            entries = [
              {
                id = "logo";
                enabled = false;
              }
              {
                id = "clock";
                enabled = true;
              }
              {
                id = "activeWindow";
                enabled = true;
              }
              {
                id = "spacer";
                enabled = true;
              }
              {
                id = "workspaces";
                enabled = true;
              }
              {
                id = "spacer";
                enabled = true;
              }
              {
                id = "tray";
                enabled = true;
              }
              {
                id = "statusIcons";
                enabled = true;
              }
              {
                id = "power";
                enabled = true;
              }
            ];
            tray = {
              background = true;
            };
            workspaces = {
              showWindows = false;
              showUnoccupied = false;
              label = "";
              activeLabel = "";
              occupiedLabel = "";
              shown = 10;
              activeTrail = true;
              displayType = "text";
            };
          };
          border = {
            thickness = 1;
            rounding = 20;
          };
          dashboard = {
            showWeather = false;
          };
          launcher = {
            showOnHover = false;
            actionPrefix = "/";
          };
          osd.enableMicrophone = true;
        };
      };

      # Don't start in other sessions (e.g. KDE) that also reach the wayland target
      systemd.user.services.caelestia.Unit.ConditionEnvironment = "XDG_CURRENT_DESKTOP=Hyprland";

      myHyprland.binds = [
        {
          key = "Super_L";
          dsp = "exec_cmd";
          arg = "caelestia shell drawers toggle launcher";
          flags.release = true;
        }
        {
          key = "SUPER + L";
          dsp = "exec_cmd";
          arg = "caelestia shell lock lock";
          flags.release = true;
        }
        {
          key = "SUPER + N";
          dsp = "exec_cmd";
          arg = "caelestia shell drawers toggle sidebar";
        }
        {
          key = "SUPER + D";
          dsp = "exec_cmd";
          arg = "caelestia shell drawers toggle dashboard";
        }
        {
          key = "Print";
          dsp = "exec_cmd";
          arg = "caelestia screenshot --region --freeze";
        }
        {
          key = "CTRL + ALT + S";
          dsp = "exec_cmd";
          arg = "${pkgs.wl-clipboard}/bin/wl-paste | ${lib.getExe pkgs.swappy} -f -";
        }
        # https://github.com/caelestia-dots/shell/issues/390
        {
          key = "CTRL + ALT + B";
          dsp = "exec_cmd";
          arg = "caelestia shell -k; QT_QPA_PLATFORMTHEME=gtk3 caelestia shell -d";
        }
        {
          key = "CTRL + ALT + W";
          dsp = "exec_cmd";
          arg = "${
            lib.getExe self.packages.${system}.selectWallpaperImage
          } ${config.myUserConfig.wallpaperFolder} && ${
            lib.getExe self.packages.${system}.updateWallpaperCaelestia
          } --fallback ${../../../../wallpaper/fallback.jpg}";
        }

        # Media controls
        {
          key = "XF86AudioPlay";
          dsp = "global";
          arg = "caelestia:mediaToggle";
          flags.locked = true;
        }
        {
          key = "XF86AudioStop";
          dsp = "global";
          arg = "caelestia:mediaStop";
          flags.locked = true;
        }
        {
          key = "XF86AudioPrev";
          dsp = "global";
          arg = "caelestia:mediaPrev";
          flags.locked = true;
        }
        {
          key = "XF86AudioNext";
          dsp = "global";
          arg = "caelestia:mediaNext";
          flags.locked = true;
        }
        {
          key = "CTRL + left";
          dsp = "global";
          arg = "caelestia:mediaPrev";
          flags.locked = true;
        }
        {
          key = "CTRL + right";
          dsp = "global";
          arg = "caelestia:mediaNext";
          flags.locked = true;
        }

        # Audio controls
        {
          key = "XF86AudioMute";
          dsp = "exec_cmd";
          arg = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
          flags = {
            locked = true;
            repeating = true;
          };
        }
        {
          key = "XF86AudioRaiseVolume";
          dsp = "exec_cmd";
          arg = "wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 0.05+";
          flags = {
            locked = true;
            repeating = true;
          };
        }
        {
          key = "XF86AudioLowerVolume";
          dsp = "exec_cmd";
          arg = "wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.05-";
          flags = {
            locked = true;
            repeating = true;
          };
        }
        {
          key = "SHIFT + XF86AudioMute";
          dsp = "exec_cmd";
          arg = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
          flags = {
            locked = true;
            repeating = true;
          };
        }
        {
          key = "SHIFT + XF86AudioRaiseVolume";
          dsp = "exec_cmd";
          arg = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ 0; wpctl set-volume -l 1 @DEFAULT_AUDIO_SOURCE@ 0.05+";
          flags = {
            locked = true;
            repeating = true;
          };
        }
        {
          key = "SHIFT + XF86AudioLowerVolume";
          dsp = "exec_cmd";
          arg = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ 0; wpctl set-volume @DEFAULT_AUDIO_SOURCE@ 0.05-";
          flags = {
            locked = true;
            repeating = true;
          };
        }

        # Brightness controls
        {
          key = "XF86MonBrightnessUp";
          dsp = "global";
          arg = "caelestia:brightnessUp";
          flags = {
            locked = true;
            repeating = true;
          };
        }
        {
          key = "XF86MonBrightnessDown";
          dsp = "global";
          arg = "caelestia:brightnessDown";
          flags = {
            locked = true;
            repeating = true;
          };
        }
      ];

      wayland.windowManager.hyprland.settings = {
        layer_rule = [
          {
            match.namespace = "caelestia-.*";
            blur = true;
            blur_popups = true;
            ignore_alpha = 0.1;
          }
          {
            match.namespace = "qs-.*";
            blur = true;
          }
        ];

        permission = [
          {
            binary = lib.escapeRegex (
              lib.getExe' (lib.findFirst (p: (p.pname or null) == "quickshell")
                (throw "quickshell not found in caelestia-shell buildInputs")
                config.programs.caelestia.package.buildInputs
              ) ".quickshell-wrapped"
            );
            type = "screencopy";
            mode = "allow";
          }
        ];

        config = {
          general.gaps_out = lib.mkForce 10;
          decoration.rounding = lib.mkForce 10;
        };
      };
    };
}
