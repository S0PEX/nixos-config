# Language-independent programming setup for s0pex: tools
{
  flake.homeModules.s0pex-programming =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        bruno
        devenv
        vscode
        glab
        gitkraken
      ];

      programs.k9s.enable = true;
    };
}
