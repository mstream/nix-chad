{
  pkgs,
  sshKeygrips,
  userName,
  ...
}:
let
  migrationNotes = import ./migration-notes.nix {
    inherit pkgs sshKeygrips userName;
  };
  script = ''
    set -e

    # Collected before the activation, as it may alter the previous state
    MIGRATION_NOTES="$(${pkgs.lib.getExe migrationNotes})"

    set -x

    function apply_configuration() {
      # Activates the system which has just been built. "darwin-rebuild switch"
      # would evaluate the whole configuration again, as root does not share
      # the evaluation cache with the user.
      local SYSTEM
      SYSTEM="$(readlink -f ./result)"

      sudo -H "$SYSTEM/sw/bin/nix-env" \
        --profile /nix/var/nix/profiles/system \
        --set "$SYSTEM"
      sudo -H "$SYSTEM/sw/bin/darwin-rebuild" activate
    }

    function build_configuration() {
      local INSTALLABLE=".#darwinConfigurations.macbook.system"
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
