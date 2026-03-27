{
  description = "NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... }:
  let
    system = "x86_64-linux"; # ARMなら aarch64-linux
  in
  {
    nixosConfigurations = {

      p14s = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          ./hosts/p14s/configuration.nix

          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;

            home-manager.users.ya = import ./home.nix;
          }
        ];
      };
    };

  };
}
