{ chadLib, ... }: {
  programs.jq = chadLib.modules.mkOverridable {
    enable = true;
  };
}
