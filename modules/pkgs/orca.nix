# Not in nixpkgs (nixpkgs `orca` is the screen reader); wrap the upstream AppImage
{ self, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      packages.orca = self.lib.wrapAppImage pkgs rec {
        pname = "orca-ide";
        version = "1.4.324";
        url = "https://github.com/stablyai/orca/releases/download/v${version}/orca-linux.AppImage";
        hash = "sha256-Inga7vBi4wedvo5y+fPPPJTO7YJWrkbFN2PKV+Nu39M=";
        execArgs = " --no-sandbox";
      };
    };
}
