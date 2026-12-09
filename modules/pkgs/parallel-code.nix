# Not in nixpkgs; wrap the upstream AppImage
{
  perSystem =
    { pkgs, ... }:
    let
      pname = "parallel-code";
      version = "6.0.1";
      src = pkgs.fetchurl {
        url = "https://github.com/johannesjo/parallel-code/releases/download/v${version}/Parallel-Code-${version}.AppImage";
        hash = "sha256-Yf7L+N+O2GQAgyKhiA4G9/hPPBezQv/U3YXbOtXs5cs=";
      };
      contents = pkgs.appimageTools.extract { inherit pname version src; };
    in
    {
      packages.parallel-code = pkgs.appimageTools.wrapType2 {
        inherit pname version src;
        extraInstallCommands = ''
          install -Dm444 ${contents}/${pname}.desktop $out/share/applications/${pname}.desktop
          install -Dm444 ${contents}/usr/share/icons/hicolor/512x512/apps/${pname}.png \
            $out/share/icons/hicolor/512x512/apps/${pname}.png
          substituteInPlace $out/share/applications/${pname}.desktop \
            --replace-fail 'Exec=AppRun' 'Exec=${pname}' \
            --replace-fail 'Icon=${pname}' "Icon=$out/share/icons/hicolor/512x512/apps/${pname}.png"
        '';
      };
    };
}
