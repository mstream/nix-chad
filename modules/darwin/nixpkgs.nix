{ inputs }:
{ config, ... }:
let
  cfg = config.chad;
in
{
  nixpkgs = {
    config = {
      allowBroken = false;
      allowUnfree = !cfg.software.openSourceOnly;
    };
    overlays = import ../../overlays/nixpkgs.nix inputs;
  };
}
