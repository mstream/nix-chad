{ chadLib, config, ... }:
let
  cfg = config.chad;
  kms = cfg.editor.keyMappings;
  foldModeSpecificKeymaps = chadLib.attrsets.foldlAttrs (
    acc: mode: keymaps:
    acc
    ++ (chadLib.attrsets.mapAttrsToList (key: action: {
      inherit action key;
      mode = chadLib.constants.nvim.modes.mapTo.id mode;
    }) keymaps)
  ) [ ];

  # Neovim provides syntax tree based selection as default "an" and "in"
  # mappings, so these have to be remappable.
  selectionKeymaps =
    chadLib.core.map
      (keymap: chadLib.attrsets.merge keymap { options.remap = true; })
      (
        with kms.categorized.select.suffixes;
        [
          {
            action = "van";
            key = initialize;
            mode = "n";
          }
          {
            action = "an";
            key = increment;
            mode = "x";
          }
          {
            action = "in";
            key = decrement;
            mode = "x";
          }
        ]
      );
in
{
  programs.nixvim.keymaps =
    foldModeSpecificKeymaps (
      with chadLib.constants.nvim.modes.members;
      {
        ${command} = { };
        ${insert} = { };
        ${normal} = {
          "${kms.uncategorized.cancel}" = ":nohlsearch<CR>";
          "${kms.uncategorized.moveToBottomWindow}" = "<C-w>j";
          "${kms.uncategorized.moveToLeftWindow}" = "<C-w>h";
          "${kms.uncategorized.moveToRightWindow}" = "<C-w>l";
          "${kms.uncategorized.moveToTopWindow}" = "<C-w>k";
          "${kms.uncategorized.showKeyMappings}" = "<Cmd>WhichKey<CR>";
          "${kms.uncategorized.switchToNextTab}" = "<Cmd>bnext<CR>";
          "${kms.uncategorized.switchToPreviousTab}" = "<Cmd>bprevious<CR>";
          "${kms.categorized.close.suffixes.currentBuffer}" = "<Cmd>bdelete<CR>";
          "${kms.categorized.debug.suffixes.toggleDiagnosticsWindow}" =
            "<Cmd>Trouble diagnostics toggle<CR>";
          "${kms.categorized.refactor.suffixes.action}" =
            ":lua vim.lsp.buf.code_action()<CR>";
          "${kms.categorized.refactor.suffixes.format}" =
            "<Cmd>lua require('conform').format()<CR>";
        };
        ${visual} = { };
      }
    )
    ++ selectionKeymaps;
}
