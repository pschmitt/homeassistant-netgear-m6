{
  description = "Home Assistant custom component and development shell for the Netgear Nighthawk M6 Home Assistant integration";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs, ... }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      # pkgs.home-assistant-custom-components.netgear_m6
      overlays.default = final: prev: {
        home-assistant-custom-components = prev.home-assistant-custom-components // {
          netgear_m6 = final.callPackage ./nix/package.nix { };
        };
      };

      packages = forAllSystems (system: {
        netgear_m6 = nixpkgs.legacyPackages.${system}.callPackage ./nix/package.nix { };
        default = self.packages.${system}.netgear_m6;
      });

      devShells = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              just
              python314
              uv
            ];

            # uv's downloaded interpreters cannot run on NixOS.
            UV_PYTHON_DOWNLOADS = "never";
            UV_PYTHON = "${pkgs.python314}/bin/python3.14";
          };
        }
      );
      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt);
    };
}
