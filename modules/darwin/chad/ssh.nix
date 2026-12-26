{ lib, ... }:
{
  options = {
    chad.ssh = {
      hosts = lib.mkOption {
        type = with lib.types; attrsOf (attrsOf anything);
        default = { };
        example = {
          "*.example.com" = {
            IdentityFile = "~/.ssh/work_id_rsa";
            User = "bob";
          };
        };
        description = ''
          SSH client configuration of hosts. Attribute names are host
          patterns and values are options described in the manual of
          ssh_config.
          Private keys are not managed and have to be provided manually.
        '';
      };
    };
  };
}
