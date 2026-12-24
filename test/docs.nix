{ chadLib, ... }:
let
  docsLibPath = ../outputs/development/packages/docs/lib;
  validators = import (docsLibPath + /validators.nix) {
    inherit chadLib;
  };
  keymaps = {
    categorized = {
      "Group 1" = [
        {
          description = "do something";
          sequence = "abc";
        }
        {
          description = "do something else";
          sequence = "def";
        }
      ];
      "Group 2" = [
        {
          description = "do yet another thing";
          sequence = "ghi";
        }
      ];
    };
    uncategorized = [
      {
        description = "do a miscellaneous thing";
        sequence = "jkl";
      }
    ];
  };
  actualAst = import (docsLibPath + /neovim-keymaps-ast.nix) {
    inherit chadLib keymaps validators;
  };
  header = title: {
    t = "Header";
    c = [
      3
      [
        ""
        [ ]
        [ ]
      ]
      [
        {
          t = "Str";
          c = title;
        }
      ]
    ];
  };
  entry = text: {
    t = "Plain";
    c = [
      {
        t = "Str";
        c = text;
      }
    ];
  };
  expectedAst = [
    (header "Group 1")
    (entry "do something - abc")
    (entry "do something else - def")
    (header "Group 2")
    (entry "do yet another thing - ghi")
    (header "Miscellaneous")
    (entry "do a miscellaneous thing - jkl")
  ];
in
{
  neovimKeymapsAst = {
    expected = expectedAst;
    expr = actualAst;
  };
}
