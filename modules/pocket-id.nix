{
  config,
  ...
}:

let
  cfg = config.services.pocket-id;
in
{
  services.pocket-id = {
    enable = true;
    user = "shared";
    group = "shared";
    settings = {
      PORT = 12673;
      APP_URL = "https://auth.tchfoo.com";
      APP_NAME = "Tchfoo Account";
      TRUST_PROXY = true;
      ALLOW_USER_SIGNUPS = "withToken";
      UI_CONFIG_DISABLED = true;
      HOME_PAGE_URL = "/settings/apps";
      SMTP_ENABLED = true;
      EMAIL_VERIFICATION = "required";
      SMTP_PORT = 587;
      SMTP_TLS = "starttls";
      ENABLED_FEATURES = ''["cimd"]'';
      APPEARANCE = builtins.toJSON {
        layout = "sidebar";
        signInLayout = "card";
        radius = 0.5;
      };
    };
    credentials = config.secrets.pocket-id;
  };

  services.nginx.virtualHosts."auth.tchfoo.com" = {
    enableACME = true;
    forceSSL = true;
    extraConfig = ''
      proxy_busy_buffers_size   512k;
      proxy_buffers   4 512k;
      proxy_buffer_size   256k;
    '';

    locations = {
      "/" = {
        proxyPass = "http://127.0.0.1:${toString cfg.settings.PORT}";
        recommendedProxySettings = true;
      };
    };
  };

  services.borgmatic.configurations.raspi = {
    sqlite_databases = [
      {
        name = "pocketid";
        path = "${cfg.dataDir}/data/pocket-id.db";
      }
    ];
    source_directories = [
      cfg.dataDir
    ];
  };
}
