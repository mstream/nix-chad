/**
  Directories in which programs are installed without Nix, and a script
  which makes sure that they do not take precedence over the Nix ones.
*/
{ lib }:
let
  # Bash patterns. Only well known locations are listed, so directories
  # added on purpose, like the ones of development shells and virtual
  # environments, keep their precedence.
  manualDirectories = [
    ''"$HOME"/bin''
    ''"$HOME"/sbin''
    ''"$HOME"/.local/bin''
    ''"$HOME"/.cache/npm/global/bin''
    ''"$HOME"/Library/Python/*/bin''
    "/opt/homebrew/bin"
    "/opt/homebrew/sbin"
    "/opt/local/bin"
    "/opt/local/sbin"
    "/usr/local/bin"
    "/usr/local/sbin"
  ];

  systemDirectories = [
    "/usr/bin"
    "/bin"
    "/usr/sbin"
    "/sbin"
  ];

  toCasePattern = lib.concatStringsSep " | ";
in
{
  inherit manualDirectories;

  # Has to be compatible with both Bash and Zsh. Can be safely repeated.
  script = ''
    __chad_order_path() {
      local entry rest="$PATH:" seen=":" first="" manual="" system=""
      while [ -n "$rest" ]; do
        entry="''${rest%%:*}"
        rest="''${rest#*:}"
        case "$seen" in
          *":$entry:"*) continue ;;
        esac
        seen="$seen$entry:"
        case "$entry" in
          "") ;;
          ${toCasePattern manualDirectories}) manual="$manual:$entry" ;;
          ${toCasePattern systemDirectories}) system="$system:$entry" ;;
          *) first="$first:$entry" ;;
        esac
      done
      rest="$first$manual$system"
      export PATH="''${rest#:}"
    }
    __chad_order_path
    unset -f __chad_order_path
  '';
}
