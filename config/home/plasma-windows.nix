{ pkgs, ... }:
#window rules (mostly transparency) 
{
    programs.plasma = {
        window-rules = [
            {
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
    };
}