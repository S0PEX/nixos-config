# Expo / Metro dev server, reachable from phones on the LAN (Expo Go)
{
  flake.nixosModules.networking-expo-dev = {
    networking.firewall.allowedTCPPorts = [ 8081 ];
  };
}
