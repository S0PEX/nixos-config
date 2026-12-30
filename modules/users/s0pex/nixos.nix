{ self, ... }:
{
  flake.nixosModules.user-s0pex = {
    imports = with self.nixosModules; [
      home-manager

      # Development
      networking-expo-dev
    ];

    # No password declared: set one with `passwd` on a fresh install
    users.users.s0pex = {
      isNormalUser = true;
      description = "Artur";
      extraGroups = [
        "networkmanager"
        "wheel"
        "docker"
        "libvirtd"
      ];
    };

    home-manager.users.s0pex.imports = with self.homeModules; [
      s0pex
      s0pex-programming
      shell-fish
      theme-nordic
    ];
  };
}
