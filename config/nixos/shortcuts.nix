{ pkgs, config, ... }:
{
    environment.shellAliases = {
        editconf = "cd /etc/nixos && code .";
        update = "sudo nixos-rebuild switch";
        #update = rebuild update
        #switch = rebuild switch
        trash-gen = "sudo nix-collect-garbage -d";

        #swap nixos-rebuild/nix-collect-garbage aliases to nh
    };
}