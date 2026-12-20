{ pkgs, inputs, ... }:

{
  services.swayidle.enable = true;
  services.swayidle.package = pkgs.swayidle;
  services.swayidle.timeouts = [
    # 3 minutes turn screen off
    {
      timeout = "180";
      command = "${pkgs.brightnessctl}/bin/brightnessctl set 0";
      resumeCommand = "${pkgs.brightnessctl}/bin/brightnessctl -r";
    }
    # 10 minutes lock screen
    # { timeout = "600"; command = "${pkgs.systemd}/bin/loginctl lock-sessions"; }
    # 30 minutes suspend
    { timeout = "1800"; command = "${pkgs.systemd}/bin/loginctl lock-sessions && ${pkgs.systemd}/bin/systemctl suspend"; }
  ];
}