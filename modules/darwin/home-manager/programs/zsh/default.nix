{
  chadLib,
  config,
  lib,
  osConfig,
  ...
}:
let
  inherit (import ./abbreviations.nix { inherit lib; })
    defaultAbbreviations
    mergeAbbreviations
    toAliases
    ;

  cfg = osConfig.chad;

  capsLockRemap = {
    HIDKeyboardModifierMappingSrc = 30064771129;
    HIDKeyboardModifierMappingDst = 30064771113;
  };

  leftArrowRemap = {
    HIDKeyboardModifierMappingSrc = 30064771152;
    HIDKeyboardModifierMappingDst = 30064771300;
  };

  userKeyMapping =
    lib.optional cfg.keyboard.remapLeftArrow leftArrowRemap
    ++ lib.optional cfg.keyboard.remapCapsLock capsLockRemap;

  abbreviations = mergeAbbreviations [
    defaultAbbreviations
    cfg.terminal.abbreviations.extraAbbreviations
  ];

  defaultEnvText = builtins.readFile ./default-env.zsh;
  defaultInitText = import ./default-init.zsh.nix {
    inherit (cfg) selectNextKey selectPreviousKey;
  };
in
{
  programs.zsh = lib.mkMerge [
    (chadLib.modules.mkOverridable {
      autocd = false;
      autosuggestion = {
        enable = true;
      };
      cdpath = [ ];
      completionInit = ''
        autoload -Uz compinit && compinit
        autoload -Uz bashcompinit && bashcompinit
        source <(dhall --bash-completion-script dhall)
      '';
      dirHashes = { };
      enable = true;
      enableCompletion = true;
      history = {
        append = true;
        ignoreDups = true;
        ignoreSpace = true;
        save = 20000;
        share = true;
        size = 20000;
      };
      historySubstringSearch = { };
      localVariables = { };
      oh-my-zsh = { };
      plugins = [ ];
      prezto = {
        autosuggestions.color = "fg=blue";
        caseSensitive = true;
        color = true;
        editor = {
          dotExpansion = true;
          keymap = "vi";
          promptContext = true;
        };
        enable = true;
        extraFunctions = [ ];
        extraModules = [ ];
        historySubstring = {
          foundColor = "fg=blue";
          notFoundColor = "fg=red";
        };
        pmodules = [
          "environment"
          "homebrew"
          "terminal"
          "editor"
          "history"
          "directory"
          "spectrum"
          "utility"
          "osx"
          "archive"
          "completion"
          "fasd"
          "gpg"
          "prompt"
          "syntax-highlighting"
          "history-substring-search"
          "autosuggestions"
          "ssh"
          "command-not-found"
          "git"
          "node"
          "docker"
          "python"
        ];
        prompt = {
          pwdLength = "short";
          theme = "sorin";
        };
        syntaxHighlighting = {
          styles = {
            comment = "fg=white";
          };
        };
        utility = {
          safeOps = true;
        };
      };
      sessionVariables = { };
      shellAliases = lib.optionalAttrs cfg.terminal.abbreviations.enable (
        toAliases abbreviations
      );
      shellGlobalAliases = { };
      syntaxHighlighting = {
        enable = true;
      };
      zsh-abbr = {
        inherit abbreviations;
        enable =
          cfg.terminal.abbreviations.enable && !cfg.software.openSourceOnly;
      };
    })
    # Concatenated with the definitions of users
    {
      envExtra = ''
        ${defaultEnvText}
        # Nested non-login shells (Zellij panes) inherit __HM_SESS_VARS_SOURCED
        # from the parent and would otherwise skip home.sessionPath. Re-apply
        # here so every zsh gets those dirs, not only a fresh login shell.
        unset __HM_SESS_VARS_SOURCED
        . "${config.home.sessionVariablesPackage}/etc/profile.d/hm-session-vars.sh"
        typeset -gU path
      '';
      initContent = ''
        ${defaultInitText}
        hidutil property --set '{"UserKeyMapping":${builtins.toJSON userKeyMapping}}' > /dev/null
        unsetopt BG_NICE
        ${cfg.terminal.zshInitExtra}
      '';
      loginExtra = ''
        unsetopt BG_NICE
      '';
      profileExtra = ''
        # Re-apply after /etc/zprofile's path_helper, which rebuilds PATH.
        unset __HM_SESS_VARS_SOURCED
        . "${config.home.sessionVariablesPackage}/etc/profile.d/hm-session-vars.sh"
      '';
    }
  ];
}
