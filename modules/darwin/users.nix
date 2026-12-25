{ config, ... }:
let
  cfg = config.chad;
in
{
  users.users.${cfg.user.name} = {
    inherit (cfg.user) name;
    home = "/Users/${cfg.user.name}";
  };
}
