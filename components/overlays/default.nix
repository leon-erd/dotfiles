{ ... }:
{
  flake.overlays.default = final: prev: {
    # Removed from nixpkgs 2026-07-22 because it depended on gtk-engine-murrine (unmaintained, GTK2-only).
    # We only need the GTK3/GTK4 CSS, which doesn't use murrine at all, so keep upstream's recipe (./layan-gtk-theme/_package.nix) and just stub out the dead dependency.
    # GTK2 apps will render unstyled with this build - that's fine, we don't have any.
    layan-gtk-theme =
      (final.callPackage ./layan-gtk-theme/_package.nix {
        gtk-engine-murrine = null;
      }).overrideAttrs
        (_old: {
          propagatedUserEnvPkgs = [ ];
        });

    # Removed from nixpkgs 2025-08-20 as "only compatible with Plasma 5", but upstream's look-and-feel and plasma style use the Plasma 6 format.
    layan-kde = final.callPackage ./layan-kde/_package.nix { };

    autoraise = (prev.autoraise.override { enableExperimentalFocusFirst = true; }).overrideAttrs rec {
      version = "5.6";

      src = prev.fetchFromGitHub {
        owner = "sbmpost";
        repo = "AutoRaise";
        rev = "v${version}";
        hash = "sha256-DQyXHZPM/5rt6Vhmyhb/ienvk0ZXzg6zbVAmUYeaOVA=";
      };
    };

    # nixpkgs still packages the 2026-07-21 version, which doesn't build against Hyprland 0.57 (new render contexts).
    # Remove once nixpkgs has updated the plugin.
    hyprlandPlugins = prev.hyprlandPlugins // {
      hypr-dynamic-cursors = prev.hyprlandPlugins.hypr-dynamic-cursors.overrideAttrs {
        version = "0-unstable-2026-11-30";

        src = prev.fetchFromGitHub {
          owner = "VirtCode";
          repo = "hypr-dynamic-cursors";
          rev = "2749c9d2c4377a3bb8d37bb3358c7f11fb77f2d2";
          hash = "sha256-IKmqNsXRiaG5dMMYn7+cGZdLRS5/ihnyA+57mKa/tKU=";
        };
      };
    };
  };
}
