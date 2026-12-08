{ pkgs, ... }:

{
  home.packages = with pkgs; [ parsec-bin xdotool xlsclients]
}