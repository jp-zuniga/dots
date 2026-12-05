{
  flake.nixosModules = {
    cursor = ./cursor.nix;
    direnv = ./direnv.nix;
    docker = ./docker.nix;
    eza = ./eza;
    firefox = ./firefox;
    fish = ./fish;
    git = ./git;
    gtk = ./gtk;
    packages = ./packages.nix;
    prismlauncher = ./prismlauncher.nix;
    qbittorrent = ./qbittorrent.nix;
    qt = ./qt.nix;
    starship = ./starship;
    steam = ./steam.nix;
    sunsetr = ./sunsetr;
    yazi = ./yazi;
  };
}
