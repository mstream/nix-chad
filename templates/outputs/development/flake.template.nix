{
  description = "Development partition inputs.";

  inputs = {
    just-flake.url = "github:juspay/just-flake?rev=$JUST_FLAKE";
    lint-nix.url = "github:xc-jp/lint.nix?rev=$LINT_NIX";
    nix-unit = {
      inputs = {
        nixpkgs.follows = "nixpkgs";
        treefmt-nix.follows = "treefmt-nix";
      };
      url = "github:nix-community/nix-unit?rev=$NIX_UNIT";
    };
    nixpkgs.url = "github:nixos/nixpkgs?rev=$NIXPKGS";
    treefmt-nix = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:numtide/treefmt-nix?rev=$TREEFMT_NIX";
    };
  };

  outputs = _: { };
}
