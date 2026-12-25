{ lib, ... }:
let
  zshAbbreviations =
    import ../modules/darwin/home-manager/programs/zsh/abbreviations.nix
      {
        inherit lib;
      };
  mergedAbbreviations = zshAbbreviations.mergeAbbreviations [
    {
      a = "a";
      b = "b";
    }
    { c = "c"; }
  ];
in
{
  convertingToAliases = {
    expected = {
      noPlaceholder = "git diff";
      trailingPlaceholder = "git add";
    };
    expr = zshAbbreviations.toAliases {
      attachedPlaceholder = "nix run nixpkgs#%";
      innerPlaceholder = "docker build -t \"%\" %";
      noPlaceholder = "git diff";
      trailingPlaceholder = "git add %";
    };
  };
  mergingAbbreviations = {
    expected = {
      a = "a";
      b = "b";
      c = "c";
    };
    expr = mergedAbbreviations;
  };
}
