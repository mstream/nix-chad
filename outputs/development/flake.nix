{
  description = "Development partition inputs.";

  inputs = {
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
    treefmt-nix = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:numtide/treefmt-nix?rev=a6b1779a5e91ce6f4533c1dba3317c5f2d71510a";
    };
  };

  outputs = _: { };
}
