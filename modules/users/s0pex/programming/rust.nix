# Rust: toolchain and IDE
{
  flake.homeModules.s0pex-programming =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        gcc # linker for rustc
        cargo
        rustc
        rust-rover
      ];
    };
}
