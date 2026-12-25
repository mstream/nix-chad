{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.chad;
  logFilePath = "/Users/${cfg.user.name}/Library/Logs/disk-space-warning.log";
  script = pkgs.writeShellApplication {
    name = "disk-space-warning";
    runtimeInputs = with pkgs; [ coreutils ];
    text = ''
      warn_below_gb=${toString cfg.diskSpaceWarning.warnBelowGB}
      critical_below_gb=${toString cfg.diskSpaceWarning.criticalBelowGB}
      quiet_period_seconds=$((24 * 60 * 60))
      bytes_in_gb=1000000000

      state_dir="$HOME/.local/state/disk-space-warning"
      mkdir -p "$state_dir"

      # The Nix store and home directories share the same APFS container,
      # so checking the data volume is enough.
      free_kb=$(/bin/df -k /System/Volumes/Data | tail -n 1 | tr -s ' ' | cut -d ' ' -f 4)
      free_gb=$((free_kb * 1024 / bytes_in_gb))

      if ((free_gb < critical_below_gb)); then
        level="critical"
        title="Critically low disk space: $free_gb GB free"
        sound="Basso"
      elif ((free_gb < warn_below_gb)); then
        level="warning"
        title="Low disk space: $free_gb GB free"
        sound="Submarine"
      else
        exit 0
      fi

      now=$(date +%s)
      last=0
      if [[ -f "$state_dir/$level" ]]; then
        last=$(<"$state_dir/$level")
      fi
      if ((now - last < quiet_period_seconds)); then
        exit 0
      fi

      usage=""
      add_usage() {
        local name="$1" bytes="$2"
        if [[ "$bytes" =~ ^[0-9]+$ ]] && ((bytes >= bytes_in_gb)); then
          usage+="''${usage:+ · }$name $((bytes / bytes_in_gb)) GB"
        fi
      }
      path_size() {
        if [[ -e "$1" ]]; then
          du -s --block-size=1 "$1" 2>/dev/null | cut -f 1 || true
        fi
      }

      nix_bytes=$(
        /usr/sbin/diskutil info -plist /nix 2>/dev/null |
          /usr/bin/plutil -extract CapacityInUse raw - 2>/dev/null || true
      )
      add_usage "Nix" "$nix_bytes"
      add_usage "Colima" "$(path_size "$HOME/.colima/_lima/_disks")"
      add_usage "Xcode device support" \
        "$(path_size "$HOME/Library/Developer/Xcode/iOS DeviceSupport")"

      echo "$(date): $title ($usage)"
      /usr/bin/osascript \
        -e 'on run argv' \
        -e 'display notification (item 1 of argv) with title (item 2 of argv) sound name (item 3 of argv)' \
        -e 'end run' \
        "''${usage:-Free up some space soon}" "$title" "$sound"

      echo "$now" >"$state_dir/$level"
      # A critical notification makes a regular one redundant.
      if [[ "$level" == "critical" ]]; then
        echo "$now" >"$state_dir/warning"
      fi
    '';
  };
in
{
  config = lib.mkIf cfg.diskSpaceWarning.enable {
    assertions = [
      {
        assertion =
          cfg.diskSpaceWarning.criticalBelowGB < cfg.diskSpaceWarning.warnBelowGB;
        message = ''
          chad.diskSpaceWarning.criticalBelowGB has to be lower than
          chad.diskSpaceWarning.warnBelowGB.
        '';
      }
    ];
    launchd.user.agents.disk-space-warning = {
      serviceConfig = {
        LowPriorityIO = true;
        ProcessType = "Background";
        ProgramArguments = [ "${script}/bin/disk-space-warning" ];
        RunAtLoad = true;
        StandardErrorPath = logFilePath;
        StandardOutPath = logFilePath;
        StartCalendarInterval = [ { Minute = 5; } ];
      };
    };
  };
}
