# pkgs.stable: the stable channel, for packages broken on unstable (inherits allowUnfree)
{ inputs, ... }:
{
  flake.overlays.nixpkgs-stable = _final: prev: {
    stable = import inputs.nixpkgs-stable {
      inherit (prev.stdenv.hostPlatform) system;
      config = { inherit (prev.config) allowUnfree; };
    };
  };
}
