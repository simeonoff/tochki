# macOS-only programs and packages (ringo).
{ pkgs, ... }:
{
  imports = [
    ../programs/aerospace
    ../programs/karabiner
    ../programs/rex
  ];

  home.packages = with pkgs; [
    _1password-cli
    cmake
    mpv
    openssl
  ];
}
