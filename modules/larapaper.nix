# the service is currently running from /var/lib/misc/trmnl/
# with `docker compose up --pull always`
# TODO: package it with a NixOS module if we end up using it long term
{
  ...
}:

{
  services.nginx.virtualHosts."services.tchfoo.com".locations."/larapaper/" = {
    proxyPass = "http://localhost:4567/";
    recommendedProxySettings = true;
    extraConfig = ''
      proxy_set_header X-Forwarded-Prefix /larapaper;
    '';
  };
}
