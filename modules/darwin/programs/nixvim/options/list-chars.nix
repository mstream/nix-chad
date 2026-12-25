{ chadLib, lib, ... }:
let
  showNonPrintableCharacterSymbolsMapping = chadLib.functions.compose [
    (lib.mapAttrsToList (name: symbol: "${name}:${symbol}"))
    (lib.concatStringsSep ",")
  ];
in
showNonPrintableCharacterSymbolsMapping {
  conceal = "⚿";
  eol = "↵";
  extends = "»";
  precedes = "«";
  space = "␣";
  tab = "——⇥";
}
