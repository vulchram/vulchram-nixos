{ config, pkgs, lib, ... }:


let
  home-manager = builtins.fetchTarball https://github.com/nix-community/home-manager/archive/master.tar.gz;
  plasma-manager = builtins.fetchTarball https://github.com/nix-community/plasma-manager/archive/trunk.tar.gz;
in
{
    imports = [
      (import "${home-manager}/nixos")
    ];

    environment.systemPackages = with pkgs; [
    #desktop visual applications
        papirus-folders #might delete if i can manage by myself
        papirus-icon-theme
        eww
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

    #home-manager: configure user settings

    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;
    home-manager.sharedModules = [ (import "${plasma-manager}/modules") ];
    home-manager.backupFileExtension = "backup";
    home-manager.overwriteBackup = true;

    home-manager.users.dragon = { pkgs, ... }: {
        programs.home-manager.enable = true;
        #plasma-manager: configure kde settings declaratively
        programs.plasma = {
            enable = true;
            immutableByDefault = true;
            #overrideConfig = true;

            hotkeys.commands = {
                termKey = {
                    name = "Launch Kitty Terminal";
                    command = "kitty";
                    key = "Meta+Return";
                };
            };

            fonts = {
                general = {
                    family = "Mononoki Nerd Font";
                    pointSize = 11;
                };
                fixedWidth = {
                    family = "Mononoki Nerd Font";
                    pointSize = 11;
                };
            };

            session.sessionRestore.restoreOpenApplicationsOnLogin = "startWithEmptySession";

            input = {
                keyboard.layouts = [{
                    layout = "us";
                }];

                touchpads = [{
                    name = "DELL097D:00 04F3:311C Touchpad";
                    productId = "311c";
                    vendorId = "04f3";
                    naturalScroll = true;
                    scrollSpeed = 0.5;
                    tapToClick = true;
                    tapAndDrag = true;
                }];
            };

            kscreenlocker = {
                appearance.wallpaperPictureOfTheDay.provider = "apod";
            };

            kwin = {
                effects = {
                    shakeCursor.enable = false;
                    translucency.enable = true;
                    blur = {
                        enable = true;
                        strength = 10;
                    };
                };
                nightLight = {
                    enable = true;
                    mode = "location";
                    temperature.day = 6500;
                    temperature.night = 3900;
                    location.latitude = "29.43";
                    location.longitude = "-98.49";
                };
                scripts.polonium = {
                    enable = true;
                    settings = {
                        borderVisibility = "borderAll";
                        layout.engine = "binaryTree";
                        layout.insertionPoint = "activeWindow";
                        tilePopups = false;
                        maximizeSingleWindow = false;
                    };
                };
                tiling.padding = 20;
            };
            # menu/other panels on screen
            panels = [{
               widgets = [     #default menu
                    "org.kde.plasma.systemtray"
                    "org.kde.plasma.icontasks"
                    "org.kde.plasma.panelspacer"
                    "org.kde.plasma.marginsseparator"
                    "org.kde.plasma.digitalclock"
                    "org.kde.plasma.marginsseparator"
                    "org.kde.plasma.panelspacer"
                    "org.kde.plasma.kickoff"
               ];
               hiding = "none";
               lengthMode = "fill";
               location = "bottom";
               opacity = "translucent";
               screen = "all";
               alignment = "center";
               floating = true;
            }];

            workspace = {
                lookAndFeel = "org.kde.breezedark.desktop";
                colorScheme = "Starry";
                iconTheme = "Papirus";
                #wallpaperPictureOfTheDay.provider = "apod";
                wallpaper = "/home/dragon/Pictures/wallpapers/space-background-edited.png";
                wallpaperFillMode = "tile";
            };
            window-rules = [{
                description = "firefox transparency exceptions";
                match.window-class.value = "firefox";
                match.window-class.type = "substring";
                match.window-class.match-whole= false;
                apply = {
                    opacityactive = {
                        apply = "force";
                        value = 85;
                    };
                };
            }{
                description = "steam apps transparency exceptions";
                match.window-class.value = "steam_app";
                match.window-class.type = "substring";
                match.window-class.match-whole= false;
                 apply = {
                    opacityactive = {
                        apply = "force";
                        value = 100;
                    };
                };
            }{
                description = "game transparency exceptions";
                match.window-class.value = "Minecraft";
                match.window-class.type = "substring";
                match.window-class.match-whole= false;
                 apply = {
                    opacityactive = {
                        apply = "force";
                        value = 100;
                    };
                };
            }{
                description = "force transparency on all windows";
                match.window-types = ["normal" "dialog" "utility"];
                apply = {
                    opacityactive = {
                        apply = "force";
                        value = 72;
                    };
                    opacityinactive = {
                        apply = "force";
                        value = 70;
                    };
                };
            }];

            powerdevil = {
                AC.keyboardBrightness = 40;
                AC.whenLaptopLidClosed = "hibernate";
                battery = {
                    keyboardBrightness = 40;
                    whenLaptopLidClosed = "hibernate";
                };
                batteryLevels = {
                    criticalAction = "hibernate";
                    criticalLevel = 5;
                    lowLevel = 20;
                };
                lowBattery = {
                    dimDisplay.enable = true;
                    dimKeyboard.enable = true;
                    powerProfile = "powerSaving";
                };
            };

            session.general.askForConfirmationOnLogout = false;
        };

        #programs.kate = {
        #    enable = true;
        #    editor.theme.name = "radical";
        #};

        programs.eww = {
            enable = true;
            configDir = "/home/dragon/theming/eww-buttons";
        };

        home.stateVersion = "25.11";
    };

    #displayManager settings
    services.displayManager.sddm = {
        wayland = {
            enable = true;
            compositor = "kwin";
        };

    };
}
