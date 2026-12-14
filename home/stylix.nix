{ pkgs, ... }:

{
  stylix = {
    enable = true;
    autoEnable = true;

    base16Scheme = ./050010.yaml;

    fonts = {
      monospace = {
        package = pkgs.monocraft;
        name = "Monocraft";
      };
      sansSerif = {
        package = pkgs.monocraft;
        name = "Monocraft";
      };
      serif = {
        package = pkgs.monocraft;
        name = "Monocraft";
      };
      sizes = {
        applications = 11;
        terminal = 11;
        desktop = 11;
        popups = 11;
      };
    };

    opacity = {
      applications = 1.0;
      terminal = 0.95;
      desktop = 1.0;
      popups = 0.9;
    };

    image = null;

    cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
      size = 24;
    };

    targets = {
      hyprland.enable = false;
      waybar.enable = false;
      swaync.enable = false;
      hyprlock.enable = false;
      wofi.enable = false;
      noctalia.enable = false;
      opencode.enable = false;
      kitty.variant256Colors = true;
    };
  };
}
