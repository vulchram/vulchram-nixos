{ config, pkgs, lib, ... }:

{
    environment.systemPackages = with pkgs; [
    #desktop visual applications
        wofi
    ];
    fonts.packages = with pkgs; [
        nerd-fonts.fira-code
        nerd-fonts.mononoki
        nerd-fonts.hurmit
        nerd-fonts.symbols-only
        nerd-fonts.space-mono
        font-awesome
    ];

    #displayManager settings
    services.displayManager.sddm = {
        wayland = {
            enable = true;
            compositor = "kwin";
        };

    };
}
