{
  description = "An opinionated MacOS setup.";

  inputs = {
    flake-parts = {
      inputs.nixpkgs-lib.follows = "nixpkgs";
      url = "github:hercules-ci/flake-parts?rev=$FLAKE_PARTS";
    };
    home-manager = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/home-manager?rev=$HOME_MANAGER";
    };
    nix-darwin = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-darwin/nix-darwin?rev=$NIX_DARWIN";
    };
    nix-rosetta-builder = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:cpick/nix-rosetta-builder?rev=$NIX_ROSETTA_BUILDER";
    };
    nixpkgs.url = "github:nixos/nixpkgs?rev=$NIXPKGS";
    nixvim = {
      inputs.flake-parts.follows = "flake-parts";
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
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:thomashoneyman/purescript-overlay?rev=$PURESCRIPT_OVERLAY";
    };
    yants = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:divnix/yants?rev=$YANTS";
    };
  };

  outputs =
    inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } ./outputs;
}
