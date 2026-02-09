{ pkgs, ... }:
#window rules (mostly transparency) 
{
    programs.plasma = {
        window-rules = [{
            description = "godot transparency exceptions";
            match.window-class.value = "godot";
            match.window-class.type = "substring";
            match.window-class.match-whole= false;
            apply = {
                opacityactive = {
                    apply = "force";
                    value = 100;
                };
            };
        }{
            description = "gimp transparency exceptions";
            match.window-class.value = "gimp";
            match.window-class.type = "substring";
            match.window-class.match-whole= false;
            apply = {
                opacityactive = {
                    apply = "force";
                    value = 100;
                };
            };
        }
            {
            description = "firefox transparency exceptions";
            match.window-class.value = "firefox";
            match.window-class.type = "substring";
            match.window-class.match-whole= false;
            apply = {
                opacityactive = {
                    apply = "force";
                    value = 100;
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
                    value = 92;
                };
                opacityinactive = {
                    apply = "force";
                    value = 90;
                };
            };
        }];
    };
}