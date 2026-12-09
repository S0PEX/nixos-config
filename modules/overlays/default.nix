# Applies every overlay in this folder (flake.overlays.*) system-wide;
# Home Manager sees them too via useGlobalPkgs.
{ self, ... }:
{
  flake.nixosModules.config.nixpkgs.overlays = builtins.attrValues self.overlays;
}
