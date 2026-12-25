{
  pkgs,
  system,
  userName,
  ...
}:
let
  migrationNotes = import ./migration-notes.nix {
    inherit pkgs userName;
  };
  script = ''
    set -e

    # Collected before the activation, as it may alter the previous state
    MIGRATION_NOTES="$(${pkgs.lib.getExe migrationNotes})"

    set -x

    function apply_configuration() {
      local CONFIGURATION=".#macbook.${system}"

      sudo ./result/sw/bin/darwin-rebuild switch \
        --flake "$CONFIGURATION" \
        --print-build-logs \
        --show-trace
    }

    function build_configuration() {
      local INSTALLABLE=".#darwinConfigurations.macbook.${system}.system"
      nix build \
        --experimental-features 'nix-command flakes' \
        --print-build-logs \
        --show-trace \
        "$INSTALLABLE"
    }

    function reset_launchpad() {
      defaults write com.apple.dock ResetLaunchPad -bool true 
    }

    build_configuration
    # reset_launchpad
    apply_configuration

    { set +x; } 2>/dev/null

    if [[ -n "$MIGRATION_NOTES" ]]; then
      printf '\n=== Migration notes ===\n\n%s\n\n' "$MIGRATION_NOTES"
    fi
  '';
  scriptBin = pkgs.writeShellScriptBin "switch" script;
in
scriptBin
