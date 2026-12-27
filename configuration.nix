{ config, pkgs, lib, user, ... }: {
  nixpkgs.hostPlatform = "aarch64-darwin";

  system.stateVersion = 7;
  system.primaryUser = user.username;

  nix.enable = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
    "fetch-tree"
  ];

  users.users.${user.username}.home = "/Users/${user.username}"; 

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    
    extraSpecialArgs = {
      inherit user;
    };

    users.${user.username} = import ./home.nix;
  };
}
