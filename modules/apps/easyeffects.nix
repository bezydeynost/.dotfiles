{ pkgs, ... }: {
  environment.systemPackages = [ pkgs.easyeffects ];
  programs.dconf.enable = true;

  hjem.users.bezydeynost.systemd.services.easyeffects = {
    enable = true;
    description = "Easyeffects daemon";
    after = [
      "graphical-session.target"
      "pipewire.service"
    ];
    wants = [ "pipewire.service" ];
    partOf = [
      "graphical-session.target"
      "pipewire.service"
    ];

    wantedBy = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.easyeffects}/bin/easyeffects --hide-window --service-mode ";
      ExecStop = "${pkgs.easyeffects}/bin/easyeffects --quit";
      KillMode = "mixed";
      Restart = "on-failure";
      RestartSec = 5;
      TimeoutStopSec = 10;
    };
  };
}
