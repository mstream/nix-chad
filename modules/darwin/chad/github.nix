{ lib, ... }:
{
  options = {
    chad.github = {
      aliases = lib.mkOption {
        type = with lib.types; attrsOf str;
        default = { };
        example = {
          my-issues = "issue list --assignee @me";
          web = "!gh repo view --web \"$@\"";
        };
        description = ''
          Aliases of GitHub CLI commands. Attribute names are used as
          subcommands of gh. Values are commands without the leading "gh",
          or shell expressions when they start with "!".
          They are also available in directories where the GH_CONFIG_DIR
          variable is set with the terminal.directoryVariables option, as
          long as it points to a directory inside of the home directory.
        '';
      };
    };
  };
}
