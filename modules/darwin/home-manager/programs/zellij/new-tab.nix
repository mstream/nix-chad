/**
  Opens a new Zellij tab, unless there are already as many of them as can
  be accessed with the digit keys. Zellij does not have such a limit.

  It can still be exceeded with the "+" button of the tab bar, which can't
  be intercepted. The same applies to breaking a pane into a new tab, so
  there is no key binding for it.
*/
{
  maxTabs,
  pkgs,
  zellij,
}:
pkgs.writeShellApplication {
  name = "zellij-new-tab";
  runtimeInputs = [
    pkgs.coreutils
    pkgs.flock
    pkgs.jq
    zellij
  ];
  text = ''
    # Quickly repeated key presses would otherwise exceed the limit
    exec 9>"''${TMPDIR:-/tmp}/zellij-new-tab-$(id -u)-$ZELLIJ_SESSION_NAME.lock"
    flock 9

    count="$(zellij action list-tabs --json | jq length)"

    if [[ "$count" -ge ${toString maxTabs} ]]; then
      zellij prompt notify "Close one of the ${toString maxTabs} tabs first" \
        --title "Too many tabs" \
        --no-pane-name \
        --no-tab-name \
        --timeout 3s
    else
      zellij action new-tab
    fi
  '';
}
