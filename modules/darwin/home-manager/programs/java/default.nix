{ chadLib, ... }: {
  programs.java = chadLib.modules.mkOverridable {
    enable = true;
  };
}
