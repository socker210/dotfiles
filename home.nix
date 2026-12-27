{ config, pkgs, lib, user, ... }:

{
  home.stateVersion = "26.11";

  programs.vim.enable = true;

  programs.git = {
    enable = true;

    settings = {
      user = {
        name = user.git.name;
        email = user.git.email; 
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
