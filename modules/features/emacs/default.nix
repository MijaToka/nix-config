{ moduleWithSystem, inputs, ... }: {
  flake.nixosModules.emacs = moduleWithSystem (
    _: { pkgs, ... }: {
      services.emacs = {
        enable = true;
        package = pkgs.emacs-pgtk;
        #    package = pkgs.emacsWithDoom {
        #      doomDir = ./doom.d;
        #      doomLocalDir = "~/.local/share/nix-doom";
        #    };
      };
    }
  );
  perSystem =
    { pkgs, ... }:
    {
      packages.emacs = inputs.wrapper-modules.wrappers.emacs.wrap { inherit pkgs; };
    };
}
