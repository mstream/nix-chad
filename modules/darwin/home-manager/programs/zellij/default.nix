{
  chadLib,
  lib,
  osConfig,
  ...
}:
let
  cfg = osConfig.chad;

  actions = chadLib.enum.create {
    memberNames = [
      "breakPane"
      "closeFocus"
      "closeTab"
      "goToTab"
      "halfPageScrollDown"
      "halfPageScrollUp"
      "moveFocus"
      "newPane"
      "newTab"
      "scrollDown"
      "scrollUp"
      "search"
      "searchInput"
      "searchToggleOption"
      "switchToMode"
      "toggleFocusFullScreen"
      "togglePaneFrames"
      "toggleTab"
    ];
    name = "actions";
  };
  directions = chadLib.enum.create {
    memberNames = [
      "down"
      "left"
      "right"
      "up"
    ];
    name = "directions";
  };
  modes = chadLib.enum.create {
    mappings = {
      key = {
        enterSearch = "entersearch";
        locked = "locked";
        move = "move";
        normal = "normal";
        pane = "pane";
        renamePane = "renamepane";
        renameTab = "renametab";
        resize = "resize";
        scroll = "scroll";
        search = "search";
        session = "session";
        tab = "tab";
        tmux = "tmux";
      };
    };
    memberNames = [
      "enterSearch"
      "locked"
      "move"
      "normal"
      "pane"
      "renamePane"
      "renameTab"
      "resize"
      "scroll"
      "search"
      "session"
      "tab"
      "tmux"
    ];
    name = "modes";
  };
  modeGroups = chadLib.enum.create {
    mappings = {
      key = {
        sharedAmong = "shared_among";
        sharedExcept = "shared_except";
      };
    };
    memberNames = [
      "sharedAmong"
      "sharedExcept"
    ];
    name = "modeGroups";
  };
  plugins = chadLib.enum.create {
    mappings = {
      key = {
        welcomeScreen = "welcome-screen";
      };
    };
    memberNames = [
      "welcomeScreen"
    ];
    name = "plugins";
  };
  searchOptions = chadLib.enum.create {
    memberNames = [
      "caseSensitivity"
    ];
    name = "searchOptions";
  };
  keys = import ./keys.nix {
    inherit
      actions
      chadLib
      directions
      modes
      modeGroups
      plugins
      searchOptions
      ;
  };
in
{
  programs.zellij = chadLib.modules.mkOverridable {
    enable = true;
    enableBashIntegration = false;
    enableFishIntegration = false;
    enableZshIntegration = false;
    settings = {
      auto_layout = true;
      copy_on_select = true;
      default_layout = "default";
      default_mode = modes.mapTo.key modes.members.normal;
      disable_session_metadata = false;
      keybinds = import ./keybinds.nix {
        inherit
          lib
          chadLib
          directions
          keys
          modes
          searchOptions
          ;
        kms = cfg.terminal.keyMappings;
      };
      mirror_session = false;
      mouse_mode = true;
      on_force_close = "quit";
      plugins = import ./plugins.nix { inherit keys; };
      scroll_buffer_size = 20000;
      serialize_pane_viewport = false;
      session_serialization = true;
      simplified_ui = false;
      theme = "gruvbox";
      themes = import ./themes.nix;
      styled_underlines = true;
      support_kitty_keyboard_protocol = true;
      ui = {
        pane_frames = {
          hide_session_name = true;
          rounded_corners = true;
        };
      };
      window = {
        default_shell = "zsh";
        option_as_alt = "Both";
      };
    };
  };
}
