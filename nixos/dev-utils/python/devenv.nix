{
  languages.python = {
    enable = true;
    version = "3.12";
    # package = pkgs.python3.withPackages (ps: [
    #   ps.numpy
    # ]);
    venv.enable = true;
    uv = {
      enable = true;
      # sync = {
      #   enable = true;
      #   allGroups = true;
      #   # allExtras = true;
      # };
    };
  };
}
