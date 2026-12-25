{ config, pkgs, ... }:
let
  cfg = config.chad;
in
{
  # The font used by the terminal
  fonts.packages = [
    pkgs.nerd-fonts.jetbrains-mono
  ]
  ++ cfg.extraFonts pkgs;
}
