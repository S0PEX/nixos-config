# Web: Node.js and PHP
{
  flake.homeModules.s0pex-programming =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        phpstorm
        nodejs_24
      ];
    };
}
