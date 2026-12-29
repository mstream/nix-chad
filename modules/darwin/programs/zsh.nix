{ lib, ... }:
{
  programs.zsh = {
    enable = true;
    # Completion and prompt are initialized by the Zsh configuration of the
    # user. Doing it here as well slows down the start of every shell.
    enableGlobalCompInit = lib.mkDefault false;
    promptInit = lib.mkDefault "";
  };
}
