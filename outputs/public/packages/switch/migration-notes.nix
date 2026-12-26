/**
  Prints instructions for manual steps which are required after applying
  the configuration. It has to be run before the activation, as that is
  when the previous state can still be inspected.

  Every note has to be printed only when it is relevant for the machine.
  Notes can be deleted once everybody is expected to have migrated.
*/
{
  pkgs,
  sshKeygrips,
  userName,
  ...
}:
pkgs.writeShellApplication {
  name = "migration-notes";
  runtimeInputs = with pkgs; [
    coreutils
    gnugrep
  ];
  text = ''
    # 2026-12, NixOS 26.11: Firefox data directory has changed
    firefox_profile() {
      local support="$HOME/Library/Application Support"
      if [[ ! -e "$support/Firefox/Profiles/${userName}/places.sqlite" ]]; then
        return
      fi
      cat <<'EOF'
    * Firefox starts with an empty profile

      Its data directory has changed, because macOS 27 does not let this
      build of Firefox use the previous one. To bring back your history,
      passwords and settings, quit Firefox and run:

        cd ~/Library/Application\ Support
        mv org.nixos.firefox org.nixos.firefox.empty
        mv Firefox org.nixos.firefox

      Then switch again to restore links to the managed files. To start
      afresh instead, delete the "Firefox" directory.

    EOF
    }

    # 2026-12: antigravity-cli is no longer managed by Nix Chad
    antigravity_policy() {
      local policy="$HOME/.gemini/policies/custom.toml"
      local source
      source=$(readlink "$policy" || true)
      if [[ "$source" != /nix/store/*-home-manager-files/* ]]; then
        return
      fi
      cat <<EOF
    * Antigravity CLI policy has been removed

      Nix Chad does not manage Antigravity CLI anymore. To keep the
      policy as a regular file, run:

        install -m 644 "$source" ~/.gemini/policies/custom.toml

    EOF
    }

    # 2026-12: hooks of cloned repositories are no longer trusted
    git_hooks() {
      if ! grep --quiet 'hooksPath = "\?\.githooks' "$HOME/.config/git/config" 2>/dev/null; then
        return
      fi
      cat <<'EOF'
    * Git does not run hooks from .githooks directories anymore

      It allowed any cloned repository to execute its code. To use the
      hooks of a repository which you trust, run inside of it:

        git config core.hooksPath .githooks

    EOF
    }

    # Not tied to any version. The file is created by "git config --global"
    # only when the managed one does not exist, but also by other tools.
    git_config_override() {
      if [[ ! -e "$HOME/.gitconfig" ]]; then
        return
      fi
      cat <<'EOF'
    * ~/.gitconfig overrides the managed Git configuration

      Git reads it after the file managed by Nix Chad, so for example an
      e-mail address defined there is used instead of the ones of your
      alternative Git identities. Unless this is what you want, move its
      contents to your Nix Chad configuration and delete the file.

    EOF
    }

    # 2026-12: Bash and SSH are now managed by Nix Chad
    replaced_file() {
      local file="$1"
      local option="$2"
      if [[ ! -f "$file" || -L "$file" ]]; then
        return
      fi
      cat <<EOF
    * $file has been replaced

      It is managed by Nix Chad now. The previous version was kept with
      the ".backup" suffix. Move what you still need from it to the
      "$option" option.

    EOF
    }

    # 2026-12: chad.gpg.defaultKey is no longer used for SSH authentication
    gpg_ssh_keys() {
      local control="$HOME/.gnupg/sshcontrol"
      local configured=" ${pkgs.lib.toUpper (toString sshKeygrips)} "
      local keygrip
      local source
      source=$(readlink "$control" || true)
      if [[ "$source" != /nix/store/*-home-manager-files/* || ! -e "$control" ]]; then
        return
      fi
      while read -r keygrip _; do
        keygrip="''${keygrip^^}"
        if [[ ! -e "$HOME/.gnupg/private-keys-v1.d/$keygrip.key" || "$configured" == *" $keygrip "* ]]; then
          continue
        fi
        cat <<EOF
    * GPG agent does not offer one of your SSH keys anymore

      Its keygrip is not in the "chad.gpg.sshKeygrips" option. The
      "chad.gpg.defaultKey" option is used only for signing now, and
      expects a fingerprint. To keep using the key for SSH, set:

        chad.gpg.sshKeygrips = [ "$keygrip" ];

    EOF
      done <"$control"
    }

    firefox_profile
    antigravity_policy
    git_hooks
    git_config_override
    gpg_ssh_keys
    replaced_file "$HOME/.bash_profile" chad.terminal.bashInitExtra
    replaced_file "$HOME/.bashrc" chad.terminal.bashInitExtra
    replaced_file "$HOME/.profile" chad.terminal.bashInitExtra
    replaced_file "$HOME/.ssh/config" chad.ssh.hosts
  '';
}
