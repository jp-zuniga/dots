{
  conf,
  hyprland ? pkgs.hyprland,
  pkgs,
  theme,
  ...
}: let
  wrapped = pkgs.symlinkJoin {
    buildInputs = [pkgs.makeWrapper];
    meta.mainProgram = "hyprland";
    name = "hyprland-wrapped";
    paths = [hyprland];
    postBuild = ''
      rm -f $out/bin/{H,h}yprland

      makeWrapper ${hyprland}/bin/hyprland $out/bin/hyprland --add-flags "--config ${conf}"
      makeWrapper ${hyprland}/bin/Hyprland $out/bin/Hyprland --add-flags "--config ${conf}"
    '';
  };
in
  wrapped
  // {
    inherit (hyprland) version;

    override = args:
      import ./hyprland.nix {
        inherit pkgs conf theme;
        hyprland = hyprland.override args;
      };
  }
