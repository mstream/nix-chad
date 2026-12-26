/**
  Lists manually installed programs which are not used, because Nix
  provides programs of the same name. Programs installed with Homebrew are
  listed as packages, without the ones which are only dependencies.

  With the "--if-changed" option it stays silent unless the list is
  different than the last time, which makes it suitable for running with
  every new shell.
*/
{ manualDirectories, pkgs }:
pkgs.writeShellApplication {
  name = "shadowed-binaries";
  runtimeInputs = with pkgs; [
    coreutils
    gnugrep
  ];
  text = ''
    shopt -s nullglob

    state_dir="''${XDG_STATE_HOME:-$HOME/.local/state}/nix-chad"
    stamp_file="$state_dir/shadowed-binaries.stamp"
    report_file="$state_dir/shadowed-binaries.report"

    nix_dirs=(
      "/etc/profiles/per-user/$(id -un)/bin"
      /run/current-system/sw/bin
      /nix/var/nix/profiles/default/bin
    )

    manual_dirs=()
    for dir in ${toString manualDirectories}; do
      if [[ -d "$dir" ]]; then
        manual_dirs+=("$dir")
      fi
    done

    # Cheap to calculate, changes whenever a program is added or removed
    stamp() {
      if [[ ''${#manual_dirs[@]} -gt 0 ]]; then
        stat --dereference --format '%n %Y' "''${manual_dirs[@]}"
      fi
      readlink --canonicalize "''${nix_dirs[@]}" || true
    }

    # Prints nothing for dependencies of other Homebrew packages
    describe() {
      local file="$1"
      local target
      target="$(readlink --canonicalize "$file")"
      if [[ "$target" =~ ^(.*/Cellar/([^/]+)/[^/]+)/ ]]; then
        if grep --quiet '"installed_on_request": *true' \
          "''${BASH_REMATCH[1]}/INSTALL_RECEIPT.json" 2>/dev/null; then
          echo "  ''${BASH_REMATCH[2]} (Homebrew)"
        fi
      else
        echo "  $file"
      fi
    }

    list_shadowed() {
      local dir file name nix_dir
      for dir in "''${manual_dirs[@]}"; do
        for file in "$dir"/*; do
          if [[ ! -f "$file" || ! -x "$file" ]]; then
            continue
          fi
          name="''${file##*/}"
          for nix_dir in "''${nix_dirs[@]}"; do
            if [[ -x "$nix_dir/$name" ]]; then
              describe "$file"
              break
            fi
          done
        done
      done
    }

    report() {
      list_shadowed | sort --unique
    }

    print_report() {
      cat <<EOF
    Nix Chad: these programs are ignored, as Nix provides them as well:

    $1

    Uninstall them, or use their full paths. To see this list again, run:
    shadowed-binaries
    EOF
    }

    if [[ "''${1:-}" != "--if-changed" ]]; then
      current_report="$(report)"
      if [[ -n "$current_report" ]]; then
        print_report "$current_report"
      else
        echo "No programs are shadowed by the ones provided by Nix."
      fi
      exit 0
    fi

    current_stamp="$(stamp)"
    if [[ -f "$stamp_file" && "$(<"$stamp_file")" == "$current_stamp" ]]; then
      exit 0
    fi

    current_report="$(report)"
    previous_report=""
    if [[ -f "$report_file" ]]; then
      previous_report="$(<"$report_file")"
    fi

    mkdir -p "$state_dir"
    printf '%s\n' "$current_stamp" >"$stamp_file"
    printf '%s\n' "$current_report" >"$report_file"

    if [[ -n "$current_report" && "$current_report" != "$previous_report" ]]; then
      print_report "$current_report" >&2
    fi
  '';
}
