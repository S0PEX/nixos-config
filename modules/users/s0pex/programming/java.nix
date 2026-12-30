# Java: IDEs and JDKs
{
  flake.homeModules.s0pex-programming =
    { pkgs, lib, ... }:
    let
      # JDKs exposed under ~/.jdks, IntelliJ's default lookup path for Java SDKs
      jdksPath = ".jdks";
      jdks = with pkgs; [
        jdk17
        jdk21
        jdk25
      ];
    in
    {
      home = {
        packages = with pkgs; [
          datagrip
          intellij-idea
        ];

        file = lib.listToAttrs (
          map (jdk: {
            name = "${jdksPath}/${jdk.version}";
            value.source = "${jdk}/lib/openjdk";
          }) jdks
        );
      };
    };
}
