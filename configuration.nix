{ config, pkgs, lib, ... }: {
  nixpkgs.hostPlatform = "aarch64-darwin";

  system.stateVersion = 7;
  system.primaryUser = "junn";

  nix.enable = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
    "fetch-tree"
  ];

  users.users.junn.home = "/Users/junn";

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    users.junn = import ./home.nix;
  };
}
