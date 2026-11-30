{ ... }:

{
  flake.modules.homeManager.hyprlandGraphics =
    { ... }:

    {
      wayland.windowManager.hyprland.settings = {
        config = {
          general = {
            gaps_in = 3;
            gaps_out = 3;
            border_size = 2;
            col = {
              active_border = {
                colors = [
                  "rgba(33ccffff)"
                  "rgba(00ff99ff)"
                ];
                angle = 45;
              };
              inactive_border = "rgba(444444aa)";
            };
          };
          group = {
            col = {
              border_inactive = "rgba(444444aa)";
              border_active = {
                colors = [
                  "rgba(8800ffff)"
                  "rgba(aa0055ff)"
                ];
                angle = 45;
              };
            };
            groupbar.col = {
              active = "rgba(6600ccee)";
              inactive = "rgba(6600cc99)";
            };
          };
          decoration = {
            rounding = 5;
            blur = {
              size = 4;
              passes = 4;
              ignore_opacity = true;
              popups = true;
            };
          };
        };

        curve = {
          _args = [
            "linear"
            {
              type = "bezier";
              points = [
                [
                  0
                  0
                ]
                [
                  1
                  1
                ]
              ];
            }
          ];
        };

        animation = [
          {
            leaf = "borderangle";
            enabled = true;
            speed = 40;
            bezier = "linear";
            style = "loop";
          }
          {
            leaf = "layers";
            enabled = true;
            speed = 5;
            bezier = "default";
            style = "popin";
          }
        ];
      };
    };
}
