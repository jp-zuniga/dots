{
  imports = [
    ./audio.nix
    ./bluetooth.nix
    ./boot.nix
    ./fonts.nix
    ./net.nix
    ./nix.nix
    ./security.nix
    ./users.nix
    ./wayland.nix
    ./xdg.nix
  ];

  services.gnome.gnome-keyring.enable = true;
}
