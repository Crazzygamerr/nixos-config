{
  config,
  pkgs,
  ...
}: let
  user = "nextcloud";
  configDir = "/var/lib/nextcloud";
in {
  users.groups.${user} = {};
  users.users.${user} = {
    group = user;
    home = configDir;
    isSystemUser = true;
  };

  system.activationScripts.setNextcloudDir = ''
    mkdir -p ${configDir}
    chown -R ${user}:${user} ${configDir}
  '';
	environment.etc."nextcloud-admin-pass".text = builtins.readFile "/run/user/1000/secrets/nextcloud-admin-pass";

  services.nginx.virtualHosts = {
    "nextcloud.griha-yantra.duckdns.org" = {
      forceSSL = true;
      useACMEHost = "griha-yantra.duckdns.org";
    };
  };

  services.nextcloud = {
    enable = true;
    package = pkgs.nextcloud30;
    hostName = "nextcloud.griha-yantra.duckdns.org";

    #services.nextcloud.home = "/nextcloud";
		#nginx.enable = true;
		#https = true;

    maxUploadSize = "5G";
		database.createLocally = true;
    config.adminpassFile = "/etc/nextcloud-admin-pass";
		configureRedis = true;

		extraApps = {
      inherit (config.services.nextcloud.package.packages.apps) contacts calendar news onlyoffice;
    };
    extraAppsEnable = true;

		settings.enabledPreviewProviders = [
      "OC\\Preview\\BMP"
      "OC\\Preview\\GIF"
      "OC\\Preview\\JPEG"
      "OC\\Preview\\Krita"
      "OC\\Preview\\MarkDown"
      "OC\\Preview\\MP3"
      "OC\\Preview\\OpenDocument"
      "OC\\Preview\\PNG"
      "OC\\Preview\\TXT"
      "OC\\Preview\\XBitmap"
      "OC\\Preview\\HEIC"
    ];
	};
}
