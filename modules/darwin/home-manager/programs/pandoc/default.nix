{ chadLib, ... }: {
  programs.pandoc = chadLib.modules.mkOverridable {
    enable = true;
  };
}
