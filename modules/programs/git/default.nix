{
  pkgs,
  unstable,
  users,
  ...
}: {
  programs.git = {
    config = import ./git-conf.nix {inherit pkgs unstable users;};
    enable = true;
    package = unstable.gitMinimal.override {withManual = true;};
  };
}
