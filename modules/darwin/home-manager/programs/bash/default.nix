{
  chadLib,
  config,
  lib,
  osConfig,
  ...
}:
let
  inherit (import ../zsh/abbreviations.nix { inherit lib; })
    defaultAbbreviations
    mergeAbbreviations
    toAliases
    ;

  cfg = osConfig.chad;

  # Jumping to a position of the directory stack is a feature of ZSH
  supportedDefaultAbbreviations = lib.filterAttrs (
    _: expansion: !lib.hasPrefix "cd +" expansion
  ) defaultAbbreviations;

  abbreviations = mergeAbbreviations [
    supportedDefaultAbbreviations
    cfg.terminal.abbreviations.extraAbbreviations
  ];
in
{
  # ZSH remains the default shell. This one is for scripts and tools which
  # start Bash on their own, so they get the same environment.
  programs.bash = lib.mkMerge [
    (chadLib.modules.mkOverridable {
      enable = true;
      enableCompletion = true;
      historyControl = [
        "ignoredups"
        "ignorespace"
      ];
      historyFileSize = 20000;
      historySize = 20000;
      shellAliases = lib.optionalAttrs cfg.terminal.abbreviations.enable (
        toAliases abbreviations
      );
    })
    # Concatenated with the definitions of users
    {
      bashrcExtra = lib.mkMerge [
        ''
          # Nested shells inherit __HM_SESS_VARS_SOURCED from the parent and
          # would otherwise skip home.sessionPath.
          unset __HM_SESS_VARS_SOURCED
          . "${config.home.sessionVariablesPackage}/etc/profile.d/hm-session-vars.sh"
        ''
        (lib.mkAfter ''
          # Bash provided by macOS is too old for the interactive part
          [[ "''${BASH_VERSINFO[0]}" -ge 5 ]] || return
        '')
      ];
      initExtra = ''
        IGNOREEOF=1000

        set -o vi
        bind -m vi-command '"\C-${cfg.selectNextKey}": next-history'
        bind -m vi-insert '"\C-${cfg.selectNextKey}": next-history'
        bind -m vi-command '"\C-${cfg.selectPreviousKey}": previous-history'
        bind -m vi-insert '"\C-${cfg.selectPreviousKey}": previous-history'

        ${cfg.terminal.bashInitExtra}
      '';
    }
  ];
}
