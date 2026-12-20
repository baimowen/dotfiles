{ pkgs, inputs, ... }:

{
  imports = [
    inputs.babry.nixosModules.default
  ];
  programs.babry.enable = true;
  programs.babry.package = pkgs.babry;
}
