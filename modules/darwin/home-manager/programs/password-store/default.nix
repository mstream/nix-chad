{ chadLib, ... }: {
  programs.password-store = chadLib.modules.mkOverridable {
    enable = true;
  };
}
