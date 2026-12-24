{ chadLib, ... }:
{
  options = with chadLib.options; {
    chad.docker = {
      cleanUp = {
        enable = mkOption {
          type = with chadLib.types; bool;
          default = true;
          description = ''
            Periodically remove unused Docker data from the default Colima
            virtual machine and return the freed space to macOS.
            It deletes anonymous volumes and untagged images which are not
            used by any container, and build cache which has not been used
            for a week.
            Containers, tagged images and named volumes are preserved.
            Nothing happens when Colima is not running.
          '';
        };
      };
    };
  };
}
