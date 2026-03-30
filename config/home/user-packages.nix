{ pkgs, ... }:

{
  home.packages = with pkgs; [
    anki
    vesktop

    #class resources spring 2026
    godot
    racket
    swi-prolog
    rpi-imager
    unityhub
  ];
}