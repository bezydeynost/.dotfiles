{ pkgs, ... }:
{
  security.polkit.enable = true;

  hjem.users.bezydeynost.systemd.services.polkit-gnome-authentication-agent-1 = {
    enable = true;
    description = "PolicyKit Authentication Agent";
    after = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    wantedBy = [ "graphical-session.target" ];

    serviceConfig = {
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
      RestartSec = 2;
    };
  };
}
