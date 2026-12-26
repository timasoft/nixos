{ pkgs, ... }:

{
  systemd.services.autotz = {
    description = "Set timezone based on public IP";
    serviceConfig.Type = "oneshot";
    script = ''
      tz=$(${pkgs.curl}/bin/curl -fsS --max-time 10 https://ipinfo.io/timezone)
      echo "Detected timezone: $tz"
      ${pkgs.systemd}/bin/timedatectl set-timezone "$tz"
    '';
  };

  systemd.timers.autotz = {
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnBootSec = "30s";
      OnUnitActiveSec = "1h";
    };
  };

  networking.networkmanager.dispatcherScripts = [
    {
      type = "basic";
      source = pkgs.writeShellScript "autotz-dispatch" ''
        if [ "$2" = "up" ]; then
          ${pkgs.systemd}/bin/systemctl start autotz.service
        fi
      '';
    }
  ];
}
