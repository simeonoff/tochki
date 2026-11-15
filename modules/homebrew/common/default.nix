{ ... }:

{
  homebrew = {
    enable = true;
    brews = [
      "gh"
      "mas"
      "mysql"
      "mkcert"
      "ninja"
      "nss"
      "openssh"
      "rom-tools"
      "ykman"
    ];
    taps = [ ];
    casks = [
      "1password"
      "android-platform-tools"
      "bartender"
      "betterdisplay"
      "bitwarden"
      "brave-browser"
      "firefox"
      "font-symbols-only-nerd-font"
      "ghostty"
      "gpg-suite"
      "karabiner-elements"
      "raycast"
      "scroll-reverser"
      "sensiblesidebuttons"
      "the-unarchiver"
      "vesktop"
      "yubico-authenticator"
    ];
    masApps = {
      "Color Picker" = 1545870783;
      "Unsplash Wallpapers" = 1284863847;
      "Wipr 2" = 1662217862;
      "WireGuard" = 1451685025;
    };
    onActivation = {
      cleanup = "zap";
      autoUpdate = false;
      upgrade = false;
    };
    # Ensure applications are linked to /Applications
    caskArgs.appdir = "/Applications";
  };
}
