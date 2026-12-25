{ lib, ... }:
let
  bookmarkModule = lib.types.addCheck (
    lib.types.submodule (
      { name, ... }:
      {
        options = {
          name = lib.mkOption {
            type = lib.types.str;
            default = name;
            description = "Bookmark name.";
          };

          tags = lib.mkOption {
            type = lib.types.listOf lib.types.str;
            default = [ ];
            description = "Bookmark tags.";
          };

          keyword = lib.mkOption {
            type = lib.types.nullOr lib.types.str;
            default = null;
            description = "Bookmark search keyword.";
          };

          url = lib.mkOption {
            type = lib.types.str;
            description = "Bookmark url, use %s for search terms.";
          };
        };
      }
    )
    // {
      description = "bookmark submodule";
    }
  ) (x: x ? "url");

  directoryModule =
    lib.types.submodule (
      { name, ... }:
      {
        options = {
          name = lib.mkOption {
            type = lib.types.str;
            default = name;
            description = "Directory name.";
          };

          bookmarks = lib.mkOption {
            type = lib.types.listOf nodeModule;
            default = [ ];
            description = "Bookmarks within directory.";
          };

          toolbar = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = ''
              Make this the toolbar directory. Note, this does _not_
              mean that this directory will be added to the toolbar,
              this directory _is_ the toolbar.
            '';
          };
        };
      }
    )
    // {
      description = "directory submodule";
    };

  nodeModule = lib.types.either bookmarkModule directoryModule;
in
{
  options = {
    chad.browser = {
      bookmarks = lib.mkOption {
        type =
          lib.types.coercedTo (lib.types.attrsOf nodeModule) builtins.attrValues
            (lib.types.listOf nodeModule);
        default = [ ];
        example = [
          {
            name = "Nix sites";
            toolbar = true;
            bookmarks = [
              {
                name = "NixOS Search - Packages";
                keyword = "nixpkgs";
                tags = [ "nix" ];
                url = "https://search.nixos.org/packages";
              }
            ];
          }
          {
            name = "Nix Chad";
            url = "https://github.com/mstream/nix-chad";
          }
        ];
        description = ''
          Browser bookmarks.
        '';
      };
      extraExtensions = lib.mkOption {
        type = with lib.types; functionTo (listOf package);
        default = _: [ ];
        defaultText = lib.literalExpression "_: [ ]";
        example = lib.literalExpression ''
          exts: with exts; [ grammarly ];
        '';
        description = ''
          Additional Firefox extensions to be installed for the user.
        '';
      };
    };
  };
}
