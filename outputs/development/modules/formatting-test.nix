{ inputs, self, ... }:
{
  perSystem =
    { pkgs, system, ... }:
    let
      # Never built as a whole. It makes the configuration of Neovim available
      # for every system on which checks are executed.
      darwinSystem = inputs.nix-darwin.lib.darwinSystem {
        modules = [
          self.darwinModules.default
          (
            { lib, ... }:
            {
              chad.user = {
                email = "test@example.com";
                name = "test";
              };
              nixpkgs.hostPlatform = system;
              # Not needed for formatting, but expensive to build and download
              programs.nixvim = {
                performance.byteCompileLua.enable = lib.mkForce false;
                plugins = {
                  lint.enable = lib.mkForce false;
                  lsp.enable = lib.mkForce false;
                  lsp-format.enable = lib.mkForce false;
                  lsp-status.enable = lib.mkForce false;
                };
              };
            }
          )
        ];
      };
    in
    {
      checks.formatting = pkgs.callPackage ../packages/formatting-test {
        neovim = darwinSystem.config.programs.nixvim.build.package;
      };
    };
}
