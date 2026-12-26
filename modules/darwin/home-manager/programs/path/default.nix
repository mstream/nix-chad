{
  lib,
  osConfig,
  pkgs,
  ...
}:
let
  cfg = osConfig.chad;

  orderPath = import ./order-path.nix { inherit lib; };

  shadowedBinaries = import ./shadowed-binaries.nix {
    inherit (orderPath) manualDirectories;
    inherit pkgs;
  };

  warning = lib.optionalString cfg.terminal.warnAboutShadowedBinaries ''
    ${lib.getExe shadowedBinaries} --if-changed || true
  '';
in
{
  home.packages = [ shadowedBinaries ];

  programs = {
    bash = {
      # Read by all kinds of shells. In case of ZSH, it is Prezto that adds
      # the missing directories.
      bashrcExtra = lib.mkOrder 1400 ''
        for dir in ${toString orderPath.manualDirectories}; do
          if [[ -d "$dir" ]]; then
            PATH="$PATH:$dir"
          fi
        done
        unset dir
        ${orderPath.script}
      '';
      initExtra = lib.mkAfter warning;
    };
    zsh = {
      envExtra = lib.mkAfter orderPath.script;
      # Prezto alters PATH in both .zprofile and .zshrc
      initContent = lib.mkAfter ''
        ${orderPath.script}
        ${warning}
      '';
      # Login shells which are not interactive do not read .zshrc
      loginExtra = lib.mkAfter orderPath.script;
    };
  };
}
