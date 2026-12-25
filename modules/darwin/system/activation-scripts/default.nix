{
  chadLib,
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.chad;

  shortcutsSpec =
    chadLib.attrsets.generate
      (lib.attrValues chadLib.shortcuts.api.actions.members)
      (
        actionName:
        let
          actionId = chadLib.shortcuts.api.actions.mapTo.id actionName;
          combinationSpec =
            if builtins.hasAttr actionName cfg.keyboard.shortcuts then
              let
                inherit (cfg.keyboard.shortcuts.${actionName}) modifierKeys otherKey;
              in
              chadLib.shortcuts.keyCombination modifierKeys otherKey
            else
              chadLib.shortcuts.disabled;
        in
        {
          ${toString actionId} = combinationSpec;
        }
      );

  shortcutsSpecFile = pkgs.writeTextFile {
    name = "shortcutsSpec.json";
    text = builtins.toJSON shortcutsSpec;
  };

  updateShortcutsScript = pkgs.writeScript "updateShortcuts.py" ''
    #!${pkgs.python3.interpreter}

    import json
    from os.path import expanduser
    import plistlib
    import sys

    path = '/Users/${cfg.user.name}/Library/Preferences/com.apple.symbolichotkeys.plist'

    with open(path, 'rb') as f:
      plist = plistlib.load(f)

    with open(sys.argv[1], 'rb') as f:
      updates = json.load(f)

    plist['AppleSymbolicHotKeys'].update(updates)

    with open(path, 'wb') as f:
      plistlib.dump(plist, f)
  '';

  # Refreshed with every activation, so the changes made to the system
  # certificates are picked up. The previous bundle is kept on failure.
  copySystemCertificatesToNixBashScriptSource = ''
    echo "updating certificates used by Nix..." >&2
    certs_dir=$(mktemp -d)
    if /usr/bin/security export \
      -t certs \
      -f pemseq \
      -k /System/Library/Keychains/SystemRootCertificates.keychain \
      -o "$certs_dir/root.pem" \
      && /usr/bin/security export \
        -t certs \
        -f pemseq \
        -k /Library/Keychains/System.keychain \
        -o "$certs_dir/system.pem" \
      && [ -s "$certs_dir/root.pem" ]; then
      cat "$certs_dir/root.pem" "$certs_dir/system.pem" \
        > "${cfg.sslCertFilePath}.new"
      chmod 644 "${cfg.sslCertFilePath}.new"
      mv "${cfg.sslCertFilePath}.new" "${cfg.sslCertFilePath}"
    else
      echo "warning: could not export the system certificates" >&2
    fi
    rm -rf "$certs_dir"
  '';

  updateAppleSymbolicHotKeysBashScriptSource = ''
    sudo -u ${cfg.user.name} "${updateShortcutsScript}" "${shortcutsSpecFile}"
    sudo /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
    sudo killall -u ${cfg.user.name} cfprefsd
  '';
in
{
  system.activationScripts = {
    postActivation.text = ''
      ${copySystemCertificatesToNixBashScriptSource}
      ${updateAppleSymbolicHotKeysBashScriptSource}
    '';
  };
}
