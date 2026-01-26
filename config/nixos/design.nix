{ config, pkgs, lib, ... }:

{
    environment.systemPackages = with pkgs; [
    #desktop visual applications
        papirus-folders #might delete if i can manage by myself
        papirus-icon-theme
        #eww
        #kdePackages.krohnkite  #reenable when there is plasma manager support
        kdePackages.aurorae
        kde-rounded-corners
        polonium    #replacement for krohnkite while plasma manager works on support
        wofi
        themix-gui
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
