{ pkgs, ... }:
{
  programs.nixvim.plugins.lsp-status = {
    enable = true;
    # The plugin is not maintained anymore and uses deprecated functions, which
    # displays a warning on every start.
    package = pkgs.vimPlugins.lsp-status-nvim.overrideAttrs (previous: {
      postPatch = (previous.postPatch or "") + ''
        substituteInPlace lua/lsp-status/statusline.lua \
          --replace-fail \
            'vim.lsp.buf_get_clients(bufnr)' \
            'vim.lsp.get_clients({ bufnr = bufnr })'
        substituteInPlace lua/lsp-status/messaging.lua \
          --replace-fail \
            'vim.lsp.client_is_stopped(client)' \
            'not vim.lsp.get_client_by_id(client)'
      '';
    });
    settings = {
      component_separator = " ";
      current_function = true;
      diagnostics = true;
      show_filename = true;
      update_interval = 500;
    };
  };
}
