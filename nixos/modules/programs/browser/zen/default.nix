{ pkgs, inputs, ... }:

{
  # imports = [  ];
  environment.systemPackages = [
    # youwen5/zen-browser-flake & MarceColl/zen-browser-flake
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    # 0xc000022070/zen-browser-flake neeed to overlay
    # see: https://github.com/0xc000022070/zen-browser-flake#with-environmentsystempackages-or-homepackages
    # pkgs.zen-browser
  ];
}