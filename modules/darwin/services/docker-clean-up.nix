{
  chadLib,
  config,
  pkgs,
  ...
}:
let
  cfg = config.chad;
  logFilePath = "/Users/${cfg.user.name}/Library/Logs/docker-clean-up.log";
  script = pkgs.writeShellApplication {
    name = "docker-clean-up";
    runtimeInputs = with pkgs; [
      colima
      coreutils
      docker
    ];
    text = ''
      echo "$(date): starting"

      if ! colima status >/dev/null 2>&1; then
        echo "Colima is not running, skipping"
        exit 0
      fi

      # Target Colima explicitly, regardless of the active Docker context.
      export DOCKER_HOST="unix://$HOME/.colima/default/docker.sock"

      docker volume prune --force
      # Only untagged images. Adding --all would also delete tagged images
      # which have no container, including locally built ones.
      docker image prune --force
      docker builder prune --all --force --filter until=168h

      # Without trimming, the freed space is not returned to macOS.
      colima ssh -- sudo fstrim -v /mnt/lima-colima
    '';
  };
in
{
  config = chadLib.modules.mkIf cfg.docker.cleanUp.enable {
    launchd.user.agents.docker-clean-up = {
      serviceConfig = {
        LowPriorityIO = true;
        ProcessType = "Background";
        ProgramArguments = [ "${script}/bin/docker-clean-up" ];
        StandardErrorPath = logFilePath;
        StandardOutPath = logFilePath;
        # Avoid starting together with the daily Nix garbage collection
        # (3:00) and store optimisation (4:00).
        StartCalendarInterval = [
          { Minute = 15; }
          { Minute = 45; }
        ];
      };
    };
  };
}
