{ pkgs, config, ... }:
{
  #programming/development stuff
  environment.systemPackages = with pkgs; [
    #class resources spring 2026
    godot
    racket
    swi-prolog
    #framework stuff
    github-desktop
    nix-direnv
  ];
  programs.git.enable = true;
  #allow easier flake/shell environment setup
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableBashIntegration = true;
  };
  programs.bash = {
    enable = true;
    shellInit =''eval "$(direnv hook bash)"'';
  };
  #vscode setup
  programs.vscode = {
    enable = true;
    defaultEditor = true;
    extensions = with pkgs.vscode-extensions; [
      jeff-hykin.better-nix-syntax
    ];
  };
}