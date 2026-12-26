{ lib, ... }:
let
  orderPath =
    import ../../../modules/darwin/home-manager/programs/path/order-path.nix
      {
        inherit lib;
      };
in
{
  perSystem =
    { pkgs, ... }:
    let
      script = pkgs.writeText "order-path.sh" orderPath.script;
    in
    {
      checks.order-path =
        pkgs.runCommand "order-path-test"
          {
            nativeBuildInputs = with pkgs; [
              bash
              zsh
            ];
          }
          ''
            export HOME=/home/bob
            input="$HOME/bin:/opt/homebrew/bin:/venv/bin:$HOME/Library/Python/3.9/bin:/usr/bin:/run/current-system/sw/bin:/opt/homebrew/bin:/bin"
            expected="/venv/bin:/run/current-system/sw/bin:$HOME/bin:/opt/homebrew/bin:$HOME/Library/Python/3.9/bin:/usr/bin:/bin"

            for shell in "$(type -P bash)" "$(type -P zsh)"; do
              # Repeated, as shells source it more than once
              actual="$(PATH="$input" "$shell" -c '. ${script}; . ${script}; echo "$PATH"')"
              if [[ "$actual" != "$expected" ]]; then
                echo "$shell: expected $expected, but got $actual" >&2
                exit 1
              fi
            done

            touch "$out"
          '';
    };
}
