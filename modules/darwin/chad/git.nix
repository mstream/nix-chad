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
    };
  };
}
