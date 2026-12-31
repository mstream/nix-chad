# Useful commands
#
# Updating nix-chad version:
# `nix flake update`
#
# Applying nix-chad configuration:
# `nix run .#switch`
# --------------------------------

{
  description = "My Nix MacOS Environment";

  inputs = {
    nix-chad.url = "github:mstream/nix-chad/main";
  };

  outputs =
    { nix-chad, ... }:
    let
      config = {
        browser = {
          # Browser bookmarks
          bookmarks = [ ];
        };

        email = {
          # Email accounts to be used in Thunderbird.
          accounts = { };
          # Install Thunderbird.
          enable = false;
        };

        # Additional fonts to be installed.
        extraFonts = pkgs: with pkgs; [ ];

        # Additional nixpkgs packages to be accessible for the user.
        extraPackages = pkgs: with pkgs; [ ];

        # A desired font size in tools that have means to set it fixed.
        fontSize = 12;

        github = {
          # Aliases of GitHub CLI commands.
          aliases = { };
        };

        gpg = {
          # A fingerprint of a key to be used for GPG signing by default.
          # This is expected to be different for individuals.
          # The key is not part of this repository and has to be
          # provided manually.
          # GPG is not configured when it is not set.
          defaultKey = null;
          # A file with your own public key to be imported.
          publicKey = null;
          # Keygrips of keys to be used for SSH authentication.
          sshKeygrips = [ ];
        };

        keyboard = {
          # Treat Caps Lock key as Escape key.
          remapCapsLock = true;
          # Treat Left Arrow key as Right Control key.
          remapLeftArrow = false;
        };

        manageWindows = {
          # Keep windows occupy maximum available share of space
          # on desktop.
          enable = false;
          # List of application names for which automatic
          # window management should not be performed.
          exclusions = [ ];
        };

        mouse = {
          # Should content scroll opposite to the swipe/roll direction.
          naturalScrollDirection = true;
        };

        software = {
          # Use only Open Source software
          openSourceOnly = true;
        };

        terminal = {
          abbreviations = {
            # Additional abbreviation for ZSH
            extraAbbreviations = { };
          };
          # Additional key bindings for terminal emulator.
          keyBindings = [ ];
          # Additional initialization for ZSH sessions.
          zshInitExtra = "";
        };

        user = {
          email = "my-user@example.com";

          # A list of directories to be created in the home
          # directory of the user.
          # It is up to the user to provide the contents of these
          # directories.
          homeDirectories = [ ];

          # User name
          name = "my-user";
        };
      };
    in
    nix-chad.lib.chad config;
}
