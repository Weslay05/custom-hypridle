{
  description = "Auto Hypridle Starter";

  inputs = {
    nixpkgs = { url = "github:NixOS/nixpkgs/nixos-unstable"; };
    bambi-lockscreen = { url = "github:Weslay05/bambi-lockscreen"; inputs.nixpkgs.follows = "nixpkgs"; };
  };

  outputs = { self, nixpkgs,
    bambi-lockscreen, ... }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in {
      packages = forAllSystems (system: {
        default = nixpkgs.legacyPackages.${system}
          .callPackage ./default.nix {
            pkgs-bambi-lockscreen = bambi-lockscreen.packages.${system}.default;
          };
      });

      nixosModules.default = {
        imports = [ ./nixos-module.nix ];
      };

      homeManagerModules.default = {
        imports = [ ./home-module.nix ];
      };
    };
}
