{ pkgs, inputs, ... }:

{
  services.swayidle.enable = true;
  services.swayidle.package = pkgs.swayidle;
  # services.swayidle.
}