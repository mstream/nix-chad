{
  description = "An opinionated MacOS setup.";

  inputs = {
    flake-parts = {
      inputs.nixpkgs-lib.follows = "nixpkgs";
      url = "github:hercules-ci/flake-parts?rev=63bf28d1422cb81de4e64a29cb4c7b92ca5d97fc";
    };
    home-manager = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/home-manager?rev=9119e111003c5f7bacaf5c51e554f93d8c32f1f1";
    };
    nix-darwin = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-darwin/nix-darwin?rev=3b80bdb26e9ddd3fdf7490a9f5c6df329ab326b0";
    };
    nix-rosetta-builder = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:cpick/nix-rosetta-builder?rev=50e6070082e0b4fbaf67dd8f346892a1a9ed685c";
    };
    nixpkgs.url = "github:nixos/nixpkgs?rev=a70507a5bf7d2cf17e49402ec3da4471a4d2867d";
    nixvim = {
      inputs.flake-parts.follows = "flake-parts";
      url = "github:nix-community/nixvim?rev=2e1440f7a1e1664bad7f9bb8f24d403fc63caa7d";
    };
    nur = {
      inputs = {
        flake-parts.follows = "flake-parts";
        nixpkgs.follows = "nixpkgs";
      };
      url = "github:nix-community/NUR?rev=8371fb5120ce8b128514b53c12df5998ace8fa8b";
    };
    purescript-overlay = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:thomashoneyman/purescript-overlay?rev=dd87c6d6db56d4af298ccdf46c9bb50df2a4570d";
    };
    yants = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:divnix/yants?rev=8f0da0dba57149676aa4817ec0c880fbde7a648d";
    };
  };

  outputs =
    inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } ./outputs;
}
