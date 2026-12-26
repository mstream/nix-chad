{ lib, ... }:
let
  gitIdentityModule = {
    options = {
      repositoryUrl = lib.mkOption {
        description = ''
          Git repository URL.
        '';
        type = lib.types.str;
      };
      sshKeyPath = lib.mkOption {
        description = ''
          Path to a SSH private key.
        '';
        type = lib.types.str;
      };
      userEmail = lib.mkOption {
        description = ''
          Key.
        '';
        type = lib.types.str;
      };
    };
  };

  settingsType = with lib.types; attrsOf (attrsOf anything);

  repositorySettingsModule = {
    options = {
      directories = lib.mkOption {
        default = [ ];
        description = ''
          Directories with Git repositories, including the ones which do not
          have any remotes. Paths are relative to the home directory of the
          user.
        '';
        type = with lib.types; listOf str;
      };
      repositoryUrls = lib.mkOption {
        default = [ ];
        description = ''
          Patterns of Git repository URLs. It is enough for one of them to
          match any of the remotes. They are case sensitive.
        '';
        type = with lib.types; listOf str;
      };
      settings = lib.mkOption {
        description = ''
          Git settings of the matching repositories.
        '';
        type = settingsType;
      };
    };
  };
in
{
  options = {
    chad.git = {
      alternativeGitIdentities = lib.mkOption {
        type = with lib.types; listOf (submodule gitIdentityModule);
        default = [ ];
        example = [
          {
            repositoryUrl = "git@github.com:somecompany/**";
            sshKeyPath = "~/.ssh/work_id_rsa";
            userEmail = "me@somecompany.com";
          }
        ];
        description = ''
          Alternative Git identities for selected repositories. 
        '';
      };
      extraSettings = lib.mkOption {
        type = settingsType;
        default = { };
        example = {
          pull.rebase = true;
        };
        description = ''
          Additional Git settings.
        '';
      };
      repositorySettings = lib.mkOption {
        type = with lib.types; listOf (submodule repositorySettingsModule);
        default = [ ];
        example = [
          {
            repositoryUrls = [
              "git@github.com:somecompany/**"
              "https://github.com/somecompany/**"
            ];
            settings = {
              commit.gpgSign = true;
            };
          }
        ];
        description = ''
          Git settings for selected repositories. They take precedence over
          the ones used everywhere, but not over the ones set inside of a
          repository. The ones selected by a directory have a lower
          precedence than the ones selected by a URL, including alternative
          Git identities.
        '';
      };
    };
  };
}
