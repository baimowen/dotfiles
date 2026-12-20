{ inputs, ... }:

final: prev: {
  # 0xc000022070/zen-browser-flake override package
  # see: https://zen-browser-flake.nshard.com/
  zen-browser = inputs.zen-browser.packages."${pkgs.stdenv.hostPlatform.system}".default.override {
    extraPolicies = {
        DisableAppUpdate = true;
        DisableTelemetry = true;
        # more and more
    };
  };
}