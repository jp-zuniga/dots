{
  pkgs,
  theme,
  ...
}: let
  btopConf = import ./btop-conf.nix {inherit pkgs theme;};

  btopThemes = pkgs.linkFarm "btop-themes" {
    "${theme.snakeName}.theme" = pkgs.fetchurl {
      hash = "sha256-THRpq5vaKCwf9gaso3ycC4TNDLZtBB5Ofh/tOXkfRkQ=";
      url = "${theme.rawGithub}/btop/main/themes/${theme.snakeName}.theme";
    };
  };
in
  pkgs.runCommand "btop-wrapped" {
    nativeBuildInputs = [pkgs.makeWrapper];
  } ''
    mkdir -p $out/bin

    ln -sf ${pkgs.btop}/bin/btop $out/bin/btop

    wrapProgram $out/bin/btop --add-flags "--config ${btopConf} --themes-dir ${btopThemes}"
  ''
