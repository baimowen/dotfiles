{ pkgs, ... }:

{
  services.cloudflared = {
    enable = true;
    package = pkgs.cloudflared;
    "resume" = {
      default = "http_status:404";
      ingress = {
        "resume.baimowen.dpdns.org" = {
          service = "http://localhost:8080";
        };
      };
    };
  };
}