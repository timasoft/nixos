{
  config,
  pkgs,
  unstable,
  ...
}:

{
  systemd.user.services = {
    swaybg = {
      Unit = {
        Description = "Sway Background";
        After = [ "graphical-session.target" ];
        PartOf = [ "graphical-session.target" ];
        Wants = [ "cava-bg.service" ];
      };
      Service = {
        ExecStart = "${pkgs.swaybg}/bin/swaybg -i ${config.home.file.".config/niri/wallpaper.jpg".source}";
        Restart = "on-failure";
      };
      Install = {
        WantedBy = [ "graphical-session.target" ];
      };
    };

    byedpi = {
      Unit = {
        Description = "byedpi";
        After = [ "graphical-session.target" ];
        PartOf = [ "graphical-session.target" ];
      };
      Service = {
        ExecStart = "${pkgs.byedpi}/bin/ciadpi --disorder 1 --auto=torst --tlsrec 1+s";
        Restart = "on-failure";
      };
      Install = {
        WantedBy = [ "graphical-session.target" ];
      };
    };
  };
}
