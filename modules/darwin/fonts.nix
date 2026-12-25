{ lib, pkgs, ... }:
let
  nerdFonts = lib.filter lib.isDerivation (
    lib.attrValues pkgs.nerd-fonts
  );
  otherFonts = [ ];
in
{
  fonts.packages = otherFonts ++ nerdFonts;
}
