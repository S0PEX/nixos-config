# Not in nixpkgs; wrap the upstream AppImage
{ self, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      packages.parallel-code = self.lib.wrapAppImage pkgs rec {
        pname = "parallel-code";
        version = "7.2.0";
        url = "https://github.com/johannesjo/parallel-code/releases/download/v${version}/Parallel-Code-${version}.AppImage";
        hash = "sha256-QVAyV6qzjKooNwqW8EuOwh4kMrXT8CfIN5zeSedPUWU=";
        extraInstallCommands = ''
          substituteInPlace $out/share/applications/${pname}.desktop \
            --replace-fail 'Icon=${pname}' "Icon=$out/share/icons/hicolor/512x512/apps/${pname}.png"
        '';
      };
    };
}
