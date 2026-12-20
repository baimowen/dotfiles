{ pkgs, ... }:

{
  # check: pkexec echo hello
  services.polkit-gnome.enable = true;
}
