{
  chadLib,
  documentWidth,
  lib,
  pkgs,
  ...
}:
chadLib.enum.create {
  mappings = {
    config = {
      dhall = {
        args = [ "format" ];
        command = lib.getExe pkgs.dhall;
      };
      googleJavaFormat = {
        command = lib.getExe pkgs.google-java-format;
      };
      nixfmt = {
        args = [
          "--width"
          (builtins.toString documentWidth)
        ];
        command = lib.getExe pkgs.nixfmt;
      };
      prettier = {
        command = lib.getExe pkgs.prettier;
      };
      pursTidy = {
        args = [
          "format"
          "--arrow-first"
          "--config-prefer"
          "--import-sort-ide"
          "--import-wrap-auto"
          "--indent"
          "2"
          "--ribbon"
          "1"
          "--unicode-always"
          "--width"
          (builtins.toString documentWidth)
        ];
        command = lib.getExe pkgs.purs-tidy;
      };
      ruff = {
        args = [
          "format"
          "-"
        ];
        command = lib.getExe pkgs.ruff;
        stdin = true;
      };
      shfmt = {
        command = lib.getExe pkgs.shfmt;
      };
    };

    fileTypes = {
      dhall = [ "dhall" ];
      googleJavaFormat = [ "java" ];
      nixfmt = [ "nix" ];
      prettier = [ "css" ];
      pursTidy = [ "purescript" ];
      ruff = [ "python" ];
      shfmt = [
        "bash"
        "sh"
      ];
    };

    name = {
      dhall = "dhall";
      googleJavaFormat = "google-java-format";
      nixfmt = "nixfmt";
      prettier = "prettier";
      pursTidy = "purs-tidy";
      ruff = "ruff";
      shfmt = "shfmt";
    };
  };

  memberNames = [
    "dhall"
    "googleJavaFormat"
    "nixfmt"
    "prettier"
    "pursTidy"
    "ruff"
    "shfmt"
  ];

  name = "formatters";
}
