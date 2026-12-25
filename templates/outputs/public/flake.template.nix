{
  description = "Public partition inputs.";

  inputs = {
    nix-darwin = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-darwin/nix-darwin?rev=$NIX_DARWIN";
    };
    flake-parts = {
      inputs.nixpkgs-lib.follows = "nixpkgs";
      url = "github:hercules-ci/flake-parts?rev=$FLAKE_PARTS";
    };
    flake-utils.url = "github:numtide/flake-utils?rev=$FLAKE_UTILS";
    home-manager = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/home-manager?rev=$HOME_MANAGER";
    };
    nix-rosetta-builder = {
      url = "github:cpick/nix-rosetta-builder?rev=$NIX_ROSETTA_BUILDER";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixpkgs.url = "github:nixos/nixpkgs?rev=$NIXPKGS";
    nixvim = {
      inputs = {
        flake-parts.follows = "flake-parts";
      };
      url = "github:nix-community/nixvim?rev=$NIXVIM";
    };
    nur = {
      inputs = {
        flake-parts.follows = "flake-parts";
        nixpkgs.follows = "nixpkgs";
      };
      url = "github:nix-community/NUR?rev=$NUR";
    };
    purescript-overlay = {
      url = "github:thomashoneyman/purescript-overlay?rev=$PURESCRIPT_OVERLAY";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    yants = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:divnix/yants?rev=$YANTS";
    };
  };

  outputs = _: { };
}
