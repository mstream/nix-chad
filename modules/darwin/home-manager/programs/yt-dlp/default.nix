{ chadLib, ... }: {
  programs.yt-dlp = chadLib.modules.mkOverridable {
    enable = true;
  };
}
