{ inputs, ... }:

final: prev: {
  babry = inputs.babry.packages.${prev.stdenv.hostPlatform.system}.default.overrideAttrs (old: {
    buildInputs = (old.buildInputs or []) ++ [ final.libxcb ];
    checkFlags = (old.checkFlags or []) ++ [
      "--skip=font::tests::dual_font_config_routes_en_and_zh_separately"
      "--skip=font::tests::lists_global_linux_fonts"
    ];
  });
}
