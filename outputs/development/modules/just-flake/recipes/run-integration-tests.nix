{
  chadLib,
  groups,
  nixBuildCommand,
  ...
}:
let
  evaluateCommand = chadLib.nixCli.runCommand {
    command = "eval --raw --show-trace .#{{conf_attr}}.drvPath";
  };
in
{
  comment = "Run tests using example nix-chad setups.";
  groups = with groups.members; [
    test
  ];
  script = ''
    function check_configuration() {
      if [[ "{{ci}}" = "true" ]]; then
        # CI runs on Linux machines as MacOS ones are 10 times as expensive.
        # They can't build the systems, but they can evaluate them.
        ${evaluateCommand}
      else
        ${nixBuildCommand ".#{{conf_attr}}"}
      fi
    }

    cd "{{repo_root}}/examples/minimal"
    nix flake update
    check_configuration

    cd "{{repo_root}}/examples/custom"
    nix flake update
    check_configuration

    cd "{{repo_root}}/examples/module"
    nix flake update
    check_configuration

    cd "$(mktemp -d)"
    nix flake init --template "{{repo_root}}"
    sed "s%github:{{github_repo}}/main%git+file:{{repo_root}}?shallow=1%g" flake.nix >tmp.nix && mv tmp.nix flake.nix
    nix flake update
    check_configuration
  '';
}
