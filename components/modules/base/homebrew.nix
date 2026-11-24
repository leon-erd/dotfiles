{ ... }:

{
  flake.modules.darwin.homebrew =
    { inputs, config, ... }:

    {
      imports = [
        inputs.nix-homebrew.darwinModules.nix-homebrew
      ];

      nix-homebrew = {
        enable = true;
        enableRosetta = true; # for Apple Silicon
        user = config.system.primaryUser;
        # declarative tap management
        taps = { };
        mutableTaps = true; # with mutableTaps disabled, taps can no longer be added imperatively with `brew tap`
        autoMigrate = true;
      };

      homebrew = {
        enable = true;
        onActivation = {
          cleanup = "zap";
          upgrade = true;
          autoUpdate = true;
          # show live output of brew install/upgrade (download progress)
          extraFlags = [ "--verbose" ];
        };
      };
    };
}
