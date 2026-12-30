{
  flake.nixosModules.host-um790 =
    { pkgs, ... }:
    {
      networking = {
        hostName = "um790";

        hosts = {
          "127.0.0.1" = [
            "inanet"
            "inanet-keycloak"
            "inanet.local"
          ];
          "172.28.10.95" = [
            "dina-test.uebersee-museum.de"
          ];
          "172.28.10.96" = [
            "dina.uebersee-museum.de"
          ];
        };
      };

      boot = {
        loader = {
          systemd-boot = {
            enable = true;
            configurationLimit = 10;
          };

          efi.canTouchEfiVariables = true;
        };

        kernelPackages = pkgs.linuxPackages_latest;
      };

      services = {
        printing.enable = true;
        pulseaudio.enable = false;

        pipewire = {
          enable = true;
          alsa = {
            enable = true;
            support32Bit = true;
          };
          pulse.enable = true;
        };
      };

      security.rtkit.enable = true;

      programs.java.enable = true;

      system.stateVersion = "25.05";
    };
}
