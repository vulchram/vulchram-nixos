{ pkgs, config, ... }:
{
  #art programs
  environment.systemPackages = with pkgs; [
    gimp
    inkscape
    aseprite
    CuboCore.corepaint
  ];
}