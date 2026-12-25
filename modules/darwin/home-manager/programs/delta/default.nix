{ chadLib, ... }: {
  programs.delta = chadLib.modules.mkOverridable {
    enable = true;
    enableGitIntegration = true;
    options = {
      syntax-theme = "gruvbox-dark";
      line-numbers = true;
    };
  };
}
