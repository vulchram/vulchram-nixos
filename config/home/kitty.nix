{ pkgs, ... }:
{
  programs.kitty = {
    enable = true;
    #aliases
    actionAliases = {};

    enableGitIntegration = true;
    #shellIntegration.enableBashIntegration = true;

    font = {
      name = "Mononoki Nerd Font Mono";
      size = 11;
    };
    #color theme
    extraConfig = "include current-theme.conf";
  };
  xdg.configFile."kitty/themes/dragon.conf" = {
      enable = true;
      text = "# BEGIN KITTY THEME
      # dragon
      background            #181528
      foreground            #d2cff2
      cursor                #840900
      selection_background  #1e193c
      color0                #181528
      color8                #1e193c
      color1                #840900
      color9                #840900
      color2                #e3d219
      color10               #e3d219
      color3                #ff910c
      color11               #ff910c
      color4                #483e83
      color12               #483e83
      color5                #5b0058
      color13               #5b0058
      color6                #aa3605
      color14               #aa3605
      color7                #d2cff2
      color15               #d2cff2
      selection_foreground  #181528
      # END KITTY THEME";
  };
  #bash prompt color
  programs.bash = {
    enable = true;
    bashrcExtra = ''export PS1="\e[0;31m[\u@\h \W]\$ \e[m "'';
  };
}