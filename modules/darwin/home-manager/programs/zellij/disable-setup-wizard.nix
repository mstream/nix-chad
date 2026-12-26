/**
  Prevents Zellij from displaying the setup wizard in new sessions. There
  is no option for that, and the answer is kept in a file which Zellij
  modifies on its own, so it can't be a link to the Nix store.
*/
{ pkgs }:
pkgs.writeShellApplication {
  name = "disable-zellij-setup-wizard";
  runtimeInputs = with pkgs; [
    coreutils
    jq
  ];
  text = ''
    state_dir="$HOME/Library/Application Support/org.Zellij-Contributors.Zellij"
    state_file="$state_dir/desktop_integration.json"

    current_state="$(cat "$state_file" 2>/dev/null || true)"
    if ! jq --exit-status 'type == "object"' <<<"$current_state" >/dev/null 2>&1; then
      current_state='{}'
    fi

    mkdir -p "$state_dir"
    jq '.flags = ((.flags // []) + ["SetupNeverShow"] | unique)' \
      <<<"$current_state" >"$state_file.new"
    mv "$state_file.new" "$state_file"
  '';
}
