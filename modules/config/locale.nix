let
  defaultLocale = "en_US.UTF-8";
  regionalLocale = "de_DE.UTF-8";
in
{
  flake.nixosModules.config = {
    time.timeZone = "Europe/Berlin";

    i18n = {
      inherit defaultLocale;

      extraLocaleSettings = {
        LC_ADDRESS = regionalLocale;
        LC_IDENTIFICATION = regionalLocale;
        LC_MEASUREMENT = regionalLocale;
        LC_MONETARY = regionalLocale;
        LC_NAME = regionalLocale;
        LC_NUMERIC = regionalLocale;
        LC_PAPER = regionalLocale;
        LC_TELEPHONE = regionalLocale;
        LC_TIME = regionalLocale;
      };
    };

    services.xserver.xkb = {
      layout = "de";
      variant = "";
    };

    console.keyMap = "de";
  };
}
