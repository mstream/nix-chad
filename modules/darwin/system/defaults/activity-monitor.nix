{ lib, ... }: {
  config.system.defaults.ActivityMonitor =
    lib.mapAttrs (_: lib.mkDefault)
      {
        IconType = null;
        OpenMainWindow = true;
        ShowCategory = 101;
        SortColumn = null;
        SortDirection = 0;
      };
}
