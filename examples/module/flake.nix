{
  description = "My nix-darwin configuration using Nix Chad as a module";

  inputs = {
    nix-chad.url = "path:../..";
    nix-darwin.follows = "nix-chad/nix-darwin";
  };

  outputs =
    { nix-chad, nix-darwin, ... }:
    {
      darwinConfigurations.macbook = nix-darwin.lib.darwinSystem {
        modules = [
          nix-chad.darwinModules.default
          (
            { pkgs, ... }:
            {
              chad.user = {
                email = "bob@mail.com";
                name = "bob";
              };
              environment.systemPackages = [ pkgs.cowsay ];
              networking.hostName = "macbook";
              nixpkgs.hostPlatform = "aarch64-darwin";
              system.defaults.dock.orientation = "left";
            }
          )
        ];
      };
    };
}
