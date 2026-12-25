{ lib, ... }:
{
  options = {
    chad.user = {
      email = lib.mkOption {
        type = lib.types.str;
        example = "bob@example.com";
        description = ''
          User's e-mail address.
        '';
      };
      homeDirectories = lib.mkOption {
        type = lib.types.listOf lib.types.str;
        default = [ ];
        example = [
          "Development/exercises"
          "Development/presentations"
          "Development/projects"
        ];
        description = ''
          A list of directories to be created in the home
          directory of the user.
          It is up to the user to provide the contents of these
          directories.
        '';
      };
      name = lib.mkOption {
        type = lib.types.str;
        example = "bob";
        description = ''
          User's name.
        '';
      };
    };
  };
}
