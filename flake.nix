{
  description = "An opinionated MacOS setup.";

  inputs = {
    flake-parts = {
      inputs.nixpkgs-lib.follows = "nixpkgs";
      url = "github:hercules-ci/flake-parts?rev=63bf28d1422cb81de4e64a29cb4c7b92ca5d97fc";
    };
    flake-utils.url = "github:numtide/flake-utils?rev=cd489559845d81f673a12885576016c65cbe9363";
    nixpkgs.url = "github:nixos/nixpkgs?ref=a70507a5bf7d2cf17e49402ec3da4471a4d2867d";
    yants = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:divnix/yants?rev=8f0da0dba57149676aa4817ec0c880fbde7a648d";
    };
  };

  outputs = inputs: import ./outputs inputs "26.11";
}
