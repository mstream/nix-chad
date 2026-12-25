{
  programs.nixvim.plugins.trouble = {
    enable = true;
    settings = {
      auto_close = true;
      auto_preview = true;
      auto_refresh = true;
      focus = false;
      follow = true;
      indent_guides = true;
      max_items = 200;
      multiline = true;
      restore = true;
      warn_no_results = true;
    };
  };
}
