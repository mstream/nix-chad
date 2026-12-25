{ lib, ... }:
let
  universalKeyOption =
    key:
    lib.mkOption {
      default = key;
      readOnly = true;
      type = lib.types.str;
      visible = false;
    };
in
{
  imports = [
    ./browser.nix
    ./disk-space-warning.nix
    ./docker.nix
    ./editor
    ./git.nix
    ./gpg.nix
    ./keyboard.nix
    ./manage-windows.nix
    ./mouse.nix
    ./software.nix
    ./terminal
    ./user.nix
  ];

  options.chad = {
    extraFonts = lib.mkOption {
      type = with lib.types; functionTo (listOf package);
      default = _: [ ];
      defaultText = lib.literalExpression "_: [ ]";
      example = lib.literalExpression ''
        pkgs: [ pkgs.nerd-fonts.fira-code ];
      '';
      description = ''
        Additional fonts to be installed, besides the one used by the
        terminal.
      '';
    };
    extraPackages = lib.mkOption {
      type = with lib.types; functionTo (listOf package);
      default = _: [ ];
      defaultText = lib.literalExpression "_: [ ]";
      example = lib.literalExpression ''
        pkgs: with pkgs; [ cowsay ];
      '';
      description = ''
        Additional nixpkgs packages to be accessible for the user.
      '';
    };
    fontSize = lib.mkOption {
      type = lib.types.int;
      default = 12;
      example = 16;
      description = ''
        A desired font size in tools that have means to set it fixed.
      '';
    };
    initialSetup = lib.mkOption {
      default = false;
      description = ''
        Should be enabled when the switch is run for the first time
      '';
      type = lib.types.bool;
    };
    moveDownKey = universalKeyOption "j";
    moveLeftKey = universalKeyOption "h";
    moveRightKey = universalKeyOption "l";
    moveUpKey = universalKeyOption "k";
    nixpkgsReleaseVersion = lib.mkOption {
      default = lib.trivial.release;
      type = lib.types.str;
      readOnly = true;
      visible = false;
      example = "24.05";
    };
    scrollDownKey = universalKeyOption "d";
    scrollUpKey = universalKeyOption "u";
    selectNextKey = universalKeyOption "n";
    selectPreviousKey = universalKeyOption "p";
    sslCertFilePath = lib.mkOption {
      default = "/etc/nix/ca_cert.pem";
      type = lib.types.str;
      readOnly = true;
      visible = false;
      example = "/etc/ssl/certs/ca-certificates.crt";
    };
  };
}
