{ chadLib, ... }: {
  # Settings and credentials are left to the tools which update them
  programs.awscli = chadLib.modules.mkOverridable {
    enable = true;
  };
}
