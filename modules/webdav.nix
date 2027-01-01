{
  config,
  ...
}:

{
  services.webdav = {
    enable = true;
    group = "shared";
    settings = {
      port = 37494;
      behind_proxy = true;
      prefix = "/webdav";
      directory = "/var/lib/misc/webdav";
      users = [
        {
          username = "{env}DAV_USER0";
          password = "{env}DAV_PASSWORD0";
          directory = "/var/lib/misc/webdav/0";
          permissions = "CRUD";
        }
      ];
    };
    environmentFile = config.secrets.webdav.env;
  };

  services.nginx.virtualHosts."services.tchfoo.com".locations."/webdav" = {
    proxyPass = "http://127.0.0.1:${toString config.services.webdav.settings.port}";
    recommendedProxySettings = true;
    extraConfig = ''
      client_max_body_size 0;
      proxy_request_buffering off;
      proxy_buffering off;
      proxy_read_timeout 600s;
      proxy_send_timeout 600s;
    '';
  };
}
