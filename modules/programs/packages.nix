{
  inputs,
  pkgs,
  theme,
  unstable,
  ...
}: let
  customizeDesktopEntries = ''
    set -eu

    for file in \
      base.desktop bluetui.desktop draw.desktop fish.desktop \
      impress.desktop math.desktop mpv.desktop nixos-manual.desktop \
      protontricks.desktop qt5ct.desktop qt6ct.desktop yazi.desktop
    do
      rm -f "$out/share/applications/$file" || true
    done

    rename() {
      [ -f "$1" ] && sed -i "s/$2/$3/" "$1" || true
    }

    rename "$out/share/applications/idea.desktop" "IntelliJ IDEA" "IDEA"
    rename "$out/share/applications/org.prismlauncher.PrismLauncher.desktop" "Prism Launcher" "Minecraft"
    rename "$out/share/applications/spotifast.desktop" "Spotifast" "Spotify"
    rename "$out/share/applications/zapfast.desktop" "ZapFast" "Whatsapp"
  '';
in {
  environment = {
    extraSetup = customizeDesktopEntries;
    systemPackages = [
      inputs.spotifast.packages."${pkgs.stdenv.hostPlatform.system}".default
      inputs.zapfast.packages."${pkgs.stdenv.hostPlatform.system}".default
      pkgs.alejandra
      pkgs.awww
      pkgs.bluetui
      pkgs.brightnessctl
      pkgs.brillo
      pkgs.bruno
      pkgs.delta
      pkgs.discord
      pkgs.hyprpicker
      pkgs.hyprshot
      pkgs.gcc
      pkgs.go
      pkgs.gopls
      pkgs.libnotify
      pkgs.microfetch
      pkgs.mpv
      pkgs.nil
      pkgs.onlyoffice-desktopeditors
      pkgs.playerctl
      pkgs.ripgrep
      pkgs.rustup
      pkgs.qview
      pkgs.tealdeer
      pkgs.tokei
      pkgs.unzip
      pkgs.uv
      pkgs.zip
      pkgs.zoxide
      unstable.darktable
      unstable.zed-editor
    ];

    variables = {
      EDITOR = "${unstable.zed-editor}/bin/zeditor";
      HYPRCURSOR_SIZE = theme.cursor.size;
      HYPRCURSOR_THEME = theme.cursor.name;
      XCURSOR_SIZE = theme.cursor.size;
      XCURSOR_THEME = theme.cursor.name;
    };
  };
}
