{ config, pkgs, lib, ... }:

{
  home.stateVersion = "26.11";

  programs.git.enable = true;
  programs.gh.enable = true;
  programs.vim.enable = true;
}
