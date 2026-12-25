{
  description = "Development partition inputs.";

  inputs = {
    flake-parts = {
      inputs.nixpkgs-lib.follows = "nixpkgs";
      url = "github:hercules-ci/flake-parts?rev=63bf28d1422cb81de4e64a29cb4c7b92ca5d97fc";
    };
    just-flake.url = "github:juspay/just-flake?rev=0e33952a4bcd16cd54ee3aba8111606c237d4526";
    lint-nix.url = "github:xc-jp/lint.nix?rev=a3e8324baec349dd65c3bd8f84a56ab295ff507f";
    nix-unit = {
      inputs = {
        nixpkgs.follows = "nixpkgs";
        treefmt-nix.follows = "treefmt-nix";
      };
      url = "github:nix-community/nix-unit?rev=3168acfa75907680a627bc933526bad458046425";
    };
    nixpkgs.url = "github:nixos/nixpkgs?rev=a70507a5bf7d2cf17e49402ec3da4471a4d2867d";
    nur = {
      inputs = {
        flake-parts.follows = "flake-parts";
        nixpkgs.follows = "nixpkgs";
      };
      url = "github:nix-community/NUR?rev=8371fb5120ce8b128514b53c12df5998ace8fa8b";
    };
    purescript-overlay = {
      url = "github:thomashoneyman/purescript-overlay?rev=dd87c6d6db56d4af298ccdf46c9bb50df2a4570d";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    treefmt-nix = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:numtide/treefmt-nix?rev=a6b1779a5e91ce6f4533c1dba3317c5f2d71510a";
    };
  };

  outputs = _: { };
}
