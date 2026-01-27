{ pkgs, ... }:

{
    programs.vscode = {
        enable = true;
        userSettings = {
            "telemetry.enableTelemetry" = false;
            "workbench.colorTheme" = "Tomorrow Night Blue";
            "editor.fontFamily" = "Mononoki Nerd Font Mono";
            "editor.formatOnPaste" = true;
        };
    };
}