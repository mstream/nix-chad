{ lib, ... }: {
  # Takes precedence over the nix-darwin defaults, which use mkDefault, but
  # still can be overridden by the user.
  environment.variables = lib.mapAttrs (_: lib.mkOverride 900) {
    EDITOR = "vim";
    LANG = "en_US.UTF-8";
    PAGER = "bat";
  };
}
