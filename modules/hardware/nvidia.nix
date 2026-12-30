{
  flake.nixosModules.nvidia =
    { config, ... }:
    {
      hardware = {
        graphics.enable = true;

        nvidia = {
          # Modesetting is required for Wayland
          modesetting.enable = true;

          powerManagement = {
            # Enable if experiencing graphical corruption after suspend/resume
            # Saves entire VRAM to /tmp/ instead of essentials
            enable = false;

            # Experimental power saving for Turing+ GPUs
            finegrained = false;
          };

          # Open source kernel module (Turing+ only)
          open = false;

          nvidiaSettings = false;

          package = config.boot.kernelPackages.nvidiaPackages.stable;
        };
      };

      services.xserver.videoDrivers = [ "nvidia" ];

      # Fixes for VA-API with nvidia and other software that uses OpenGL
      environment.sessionVariables = {
        LIBVA_DRIVER_NAME = "nvidia";
        GBM_BACKEND = "nvidia-drm";
        __GLX_VENDOR_LIBRARY_NAME = "nvidia";
      };
    };
}
