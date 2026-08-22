{
  inputs = let
    version = "26.05";
    dep = url: {
      inherit url;
      inputs.nixpkgs.follows = "nixpkgs";
    };
  in {
    flake-utils.url = "github:numtide/flake-utils";

    nixpkgs.url = "github:nixos/nixpkgs/nixos-${version}";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-xr.url = "github:nix-community/nixpkgs-xr";

    nixvim.url = "github:nix-community/nixvim/nixos-${version}";
    fjord.url = "github:unmojang/FjordLauncher";

    nur = dep "github:nix-community/nur";
    aurakle = dep "github:aurakle/nurpkgs";
    agenix = dep "github:ryantm/agenix";
    home-manager = dep "github:nix-community/home-manager/release-${version}";
    catppuccin = dep "github:catppuccin/nix/release-${version}";
    moonlight = dep "github:moonlight-mod/moonlight";
  };

  outputs = inputs@{ flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system: {
      packages = {
        nixosConfigurations = import ./system inputs system;

        homeConfigurations = import ./home inputs system;
      };
    });
}
