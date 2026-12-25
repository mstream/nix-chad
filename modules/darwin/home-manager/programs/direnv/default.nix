{ chadLib, ... }: {
  programs.direnv = chadLib.modules.mkOverridable {
    config = { };
    enable = true;
    enableZshIntegration = true;
    nix-direnv = {
      enable = true;
    };
  };
}
