# Original config by @bartoostveen, modified to suit my needs
{
  pkgs,
  config,
  ...
}: let
  domain = "cloud.valyntyler.com";
in {
  services.nextcloud = {
    enable = true;
    package = pkgs.nextcloud35;
    hostName = domain;
    config = {
      dbtype = "pgsql";
    };
    database.createLocally = true;
    configureRedis = true;
    https = true;
    maxUploadSize = "5G";
    phpOptions = {
      "opcache.memory_consumption" = "128";
      "opcache.interned_strings_buffer" = "25";
      "opcache.max_accelerated_files" = "4000";
      "opcache.revalidate_freq" = "60";
      "opcache.enable_cli" = "1";
    };
    extraApps = {
      inherit
        (pkgs.nextcloud34Packages.apps)
        # integration_immich
        # richdocuments
        calendar
        contacts
        gpoddersync
        news
        repod
        tasks
        ;
    };
    extraAppsEnable = true;
    secretFile = config.sops.secrets."nextcloud/config".path;
  };
  services.nginx.virtualHosts.${domain} = {
    forceSSL = true;
    enableACME = true;
  };
  sops.secrets."nextcloud/config".owner = "nextcloud";
}
