{
  config,
  ...
}:
let
  cfg = config.chad;

  # The image contains a copy of nixpkgs by default, for channels which are
  # disabled in the virtual machine anyway. Nix would copy the whole nixpkgs
  # to the store each time the configuration is evaluated.
  imageWithoutChannel =
    {
      config,
      lib,
      modulesPath,
      pkgs,
      ...
    }:
    {
      system.build.image = lib.mkForce (
        import (modulesPath + "/../lib/make-disk-image.nix") {
          inherit config lib pkgs;
          inherit (config.image) baseName format;
          inherit (config.virtualisation) diskSize;
          copyChannel = false;
          partitionTableType = "efi";
        }
      );
    };
in
{
  nix-rosetta-builder = {
    cores = 4;
    diskSize = "32GiB";
    enable = !cfg.initialSetup;
    memory = "16GiB";
    onDemand = true;
    onDemandLingerMinutes = 180;
    potentiallyInsecureExtraNixosModule.image.modules.qemu-efi =
      imageWithoutChannel;
  };
}
