{
  flake.nixosModules.desktop =
    { pkgs, ... }:
    {
      programs.hyprland = {
        enable = true;

        # Use UWSM to handle systemd targets such as wayland-session and graphical-session
        withUWSM = true;
      };

      environment = {
        systemPackages = with pkgs; [
          # Hyprland and dependencies
          awww # Wallpaper engine
          wayle # hyprpanel successor
          hypridle
          hyprlock

          # Wayland utilities
          kitty
          fuzzel
          nwg-look
          nwg-displays
          wl-clipboard

          # Screenshot tool
          grim
          slurp
          swappy
          satty
          flameshot
        ];

        sessionVariables = {
          NIXOS_XDG_OPEN_USE_PORTAL = "1";
          # Hint electron apps to use wayland
          NIXOS_OZONE_WL = "1";
        };
      };
    };
}
