# For Developers

## Flake inputs

### Choosing version

Inputs which are needed to build a system are defined in the root flake,
so that users can override them. Inputs which are needed only to develop
this project are defined in the `development` partition, so that users
do not have to fetch them.

Some inputs, like `nixpkgs`, have to be defined in both places. In order
to guarantee that they share the same versions, use these rules:

1. If the input repository uses tags - use them.
1. If the input repository does not use tags - use commit hashes.
1. For `nixpkgs` use commit hashes from the branch which is appropriate for this project, namely `nixpkgs-{NIXOS_RELEASE_VERSION}-darwin`.
1. For `home-manager` use commit hashes from the branch which corresponds to the `nixpkgs` version, namely `release-${NIXOS_RELEASE_VERSION}`.
1. For `nix-darwin` use commit hashes from the branch which corresponds to the `nixpkgs` version, namely `nix-darwin-${NIXOS_RELEASE_VERSION}`.
1. For `nixvim` use commit hashes from the branch which corresponds to the `nixpkgs` version, namely `nixos-${NIXOS_RELEASE_VERSION}`.

### Control version of transitive dependencies

For each input of a flake type, identify its dependencies, define them
as this project's inputs and make them being used by the input with the
help of `inputs.{NAME_OF_TRANSITIVE_INPUT}.follows` property.



