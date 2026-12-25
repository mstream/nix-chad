/**
  Checks if files are formatted by Neovim using the formatters configured in
  the darwin module.
*/
{ neovim, runCommand, ... }:
runCommand "formatting-test"
  {
    nativeBuildInputs = [ neovim ];
    sources = ../../../../test/supported-source-files;
  }
  ''
    export HOME=$(mktemp -d)
    cp -r --no-preserve=mode $sources sources
    cd sources

    result=0
    for file in \
      bash/example.bash \
      bash/spaces.sh \
      css/example.css \
      dhall/example.dhall \
      java/Main.java \
      nix/example.nix \
      purescript/Example.purs \
      python/main.py
    do
      nvim --headless "$file" -c "luafile ${./test.lua}" 2>&1 || result=1
    done

    [ "$result" -eq 0 ] && touch $out
  ''
