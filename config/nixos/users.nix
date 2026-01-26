{ config, pkgs, lib, ... }:

let
  home-manager = builtins.fetchTarball https://github.com/nix-community/home-manager/archive/master.tar.gz;
  plasma-manager = builtins.fetchTarball https://github.com/nix-community/plasma-manager/archive/trunk.tar.gz;
in
{
    imports = [
      (import "${home-manager}/nixos")
    ];

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.dragon = {
    isNormalUser = true;
    description = "Gabrielle Geppert";
    extraGroups = [ "networkmanager" "wheel" ];
  };

  #home-manager: configure user settings
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    sharedModules = [ (import "${plasma-manager}/modules") ];
    backupFileExtension = "backup";
    overwriteBackup = true;

    users.dragon = { pkgs, ... }: {
      programs.home-manager.enable = true;
      imports = [
        ../home
      ];
        #programs.eww = {
        #    enable = true;
        #    configDir = "/home/dragon/theming/eww-buttons";
        #};
      home.stateVersion = "25.11";
    };
  };
}