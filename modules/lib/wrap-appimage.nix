# Wraps an upstream AppImage and installs its desktop entry and icon
{
  flake.lib.wrapAppImage =
    pkgs:
    {
      pname,
      version,
      url,
      hash,
      execArgs ? "",
      extraInstallCommands ? "",
    }:
    let
      src = pkgs.fetchurl { inherit url hash; };
      contents = pkgs.appimageTools.extract { inherit pname version src; };
      icon = "share/icons/hicolor/512x512/apps/${pname}.png";
    in
    pkgs.appimageTools.wrapType2 {
      inherit pname version src;
      extraInstallCommands = ''
        install -Dm444 ${contents}/${pname}.desktop $out/share/applications/${pname}.desktop
        install -Dm444 ${contents}/usr/${icon} $out/${icon}
        substituteInPlace $out/share/applications/${pname}.desktop \
          --replace-fail 'Exec=AppRun' 'Exec=${pname}${execArgs}'
      ''
      + extraInstallCommands;
    };
}
