{ lib, ... }:
{
  options = {
    chad.email = {
      accounts = lib.mkOption {
        type = with lib.types; attrsOf (attrsOf anything);
        default = { };
        example = {
          personal = {
            address = "bob@gmail.com";
            flavor = "gmail.com";
            primary = true;
            realName = "Bob";
          };
        };
        description = ''
          Email accounts to be used in Thunderbird, which is installed only
          when there are any. Values are options of email accounts
          described in the manual of Home Manager. Exactly one of the
          accounts has to be the primary one.
          Messages are signed by default when the default GPG key is set.
          The public key has to be imported in Thunderbird manually.
          Passwords are not managed. Thunderbird asks for them.
        '';
      };
    };
  };
}
