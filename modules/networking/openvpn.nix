# OpenVPN client support; hosts define their own services.openvpn.servers
{
  flake.nixosModules.networking-openvpn =
    { pkgs, ... }:
    {
      # VPN up/down hooks push DNS through update-systemd-resolved
      services.resolved.enable = true;

      networking.networkmanager.plugins = [ pkgs.networkmanager-openvpn ];
    };
}
