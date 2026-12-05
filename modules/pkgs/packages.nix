{
  flake,
  lib,
  pkgs,
  theme,
  unstable,
  ...
}: let
  hyprland = "hyprland-wrapped";
  scripts = import ./scripts {inherit pkgs theme;};
  wrapped = import ./wrapped {inherit flake lib pkgs theme unstable;};
in {
  environment.systemPackages = builtins.attrValues (
    scripts // (builtins.removeAttrs wrapped [hyprland])
  );

  programs.hyprland = {
    enable = true;
    package = wrapped.${hyprland};
  };
}
