{ config, pkgs, ... }:

{
  xdg.configFile."niri/config.kdl" = {
    source = ./niri/config.kdl;
  };

  home.file.".config/niri/wallpaper.jpg".source = ../assets/wallpaper.jpg;
}
