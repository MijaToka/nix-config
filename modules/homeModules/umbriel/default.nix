{ moduleWithSystem, ... }: {
  flake.homeModules.umbriel = moduleWithSystem (
    _: { lib, pkgs, ... }: {
      imports = [ ./_homeModule.nix ];

      programs.umbriel = {
        enable = true;
        settings = {
          general = {
            autostart = [
              "${lib.getExe pkgs.noctalia}"
              "${lib.getExe pkgs.easyeffects} -w"
            ];
            mod_key = "Super";
            xwayland = true;
            show_cheatsheet = false;
          };
          layout = {
            mode = "scrolling";
            extent_presets = [
              0.33
              0.5
              0.66
              1
            ];
            scrolling = {
              default_extent_fraction = 0.5;
            };
          };
        };
      };

    }
  );
}
