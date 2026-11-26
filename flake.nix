{
  description = "Visual Pinball X and table launchers for x86_64 Linux";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      inherit (pkgs) lib;

      scope = lib.makeScope pkgs.newScope (self: {
        visual-pinball-x = self.callPackage ./pkgs/visual-pinball-x.nix { };
        buildVpxTable = self.callPackage ./pkgs/build-vpx-table.nix { };
        wrapVpxTable = self.callPackage ./pkgs/wrap-vpx-table.nix { };
        pinball-menu = self.callPackage ./pkgs/pinball-menu.nix { };
        fetchFromArchiveOrg = self.callPackage ./pkgs/fetch-from-archive-org.nix { };
        fetchArchiveOrgDir = self.callPackage ./pkgs/fetch-archive-org-dir.nix { };
      });

      # Every directory under tables/ is a table; its name is the launcher name.
      tables = lib.mapAttrs
        (name: _: scope.wrapVpxTable (scope.callPackage ./tables/${name} { }))
        (lib.filterAttrs (_: type: type == "directory")
          (lib.optionalAttrs (builtins.pathExists ./tables) (builtins.readDir ./tables)));

      player = lib.getExe scope.visual-pinball-x;
      bundled = "${scope.visual-pinball-x}/libexec/visual-pinball-x/tables";
      app = description: program: {
        type = "app";
        inherit program;
        meta = { inherit description; };
      };
      playBundled = name: description: filename: app description (lib.getExe (pkgs.writeShellApplication {
        inherit name;
        text = ''
          exec ${player} -DisableTrueFullscreen "$@" -Play ${lib.escapeShellArg "${bundled}/${filename}"}
        '';
      }));
    in {
      packages.${system} = tables // {
        default = scope.pinball-menu tables;
        inherit (scope) visual-pinball-x;
      };

      apps.${system} = {
        visual-pinball-x = app "Visual Pinball X" player;
        elasticity-test = playBundled "elasticity-test" "Elasticity test" "JP's VPX7 Rev3 Elasticity_Test.vpx";
        nudge-test = playBundled "nudge-test" "Nudge test" "Nudge Test and Calibration.vpx";
        screen-calibration = playBundled "screen-calibration" "Screen calibration" "Screen Size Calibration.vpx";
      };

      legacyPackages.${system} = scope;
    };
}
