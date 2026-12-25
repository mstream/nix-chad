{ chadLib, ... }: {
  programs.bat = chadLib.modules.mkOverridable {
    enable = true;
    config = {
      theme = "gruvbox-dark";
    };
  };
}
