{ moduleWithSystem, inputs, ... }: {
  flake.nixosModules.emacs = moduleWithSystem (
    { self', ... }: { pkgs, ... }: {
      services.emacs = {
        enable = true;
        package = pkgs.emacs-pgtk;
        #    package = pkgs.emacsWithDoom {
        #      doomDir = ./doom.d;
        #      doomLocalDir = "~/.local/share/nix-doom";
        #    };
      };
      #  nixpkgs.overlays = [ inputs.nix-doom-emacs-unstraightened.overlays.default ];
      environment.systemPackages = with pkgs; [
        ripgrep
        git
      ];
    }
  );
  perSystem =
    {
      pkgs,
      lib,
      self',
      ...
    }:
    {
      packages.emacs = inputs.wrapper-modules.wrappers.emacs.wrap { inherit pkgs; };
    };
}
