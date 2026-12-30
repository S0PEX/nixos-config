{
  flake.nixosModules.pkgs =
    { pkgs, ... }:
    {
      # System fonts for various applications
      fonts.packages = with pkgs; [
        inter # Professional UI/email sans-serif (Segoe UI-like)
        noto-fonts # General-purpose fonts
        noto-fonts-cjk-sans # CJK fonts (Chinese, Japanese, Korean)
        noto-fonts-color-emoji
        liberation_ttf
        roboto-mono
        font-awesome
        source-code-pro
        nerd-fonts.jetbrains-mono
      ];
    };
}
