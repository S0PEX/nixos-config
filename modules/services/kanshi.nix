{
  flake.nixosModules.services =
    { pkgs, ... }:
    let
      systemdTarget = "graphical-session.target";
    in
    {
      environment.systemPackages = with pkgs; [
        kanshi
      ];

      systemd.user.services.kanshi = {
        description = "Kanshi - Dynamic display configuration";

        after = [ systemdTarget ];
        partOf = [ systemdTarget ];
        wantedBy = [ systemdTarget ];

        unitConfig = {
          ConditionEnvironment = "WAYLAND_DISPLAY";
        };

        serviceConfig = {
          ExecStart = "${pkgs.kanshi}/bin/kanshi";
          Restart = "always";
          RestartSec = "10";
        };
      };
    };
}
