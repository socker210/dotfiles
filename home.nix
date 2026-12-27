{ config, pkgs, lib, ... }:

{
  home.stateVersion = "26.11";

  programs.vim.enable = true;

  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "socker210";
        email = "12390463+socker210@users.noreply.github.com";
      };

      init.defaultBranch = "main";
      core.editor = "vim";
    };
  };

  programs.gh = {
    enable = true;

    settings.git_protocol = "https";
    gitCredentialHelper.enable = true;
  };
}
