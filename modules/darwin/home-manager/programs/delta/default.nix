{ chadLib, ... }: {
  programs.delta = chadLib.modules.mkOverridable {
    enable = true;
    enableGitIntegration = true;
    options = {
      syntax-theme = "GitHub";
      line-numbers = true;
    };
  };
}
