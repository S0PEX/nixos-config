{
  flake.homeModules.s0pex =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        basicswap
        monero-gui

        # Dotfiles
        chezmoi

        # Passwords
        keepassxc

        # Browsers
        microsoft-edge
        mullvad-browser

        # Communications
        discord
        ferdium
        teams-for-linux
        rusty-teams

        # Writing
        diffpdf
        obsidian

        # Others
        gimp
        krita
        portfolio
        obs-studio
      ];
    };
}
