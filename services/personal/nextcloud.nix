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
	environment.etc."nextcloud-admin-pass".text = builtins.readFile config.home-manager.users.rishi.sops.secrets.nextcloud-admin-pass.path;

  services.nginx.virtualHosts = {

	  # Need to force the duck domain to use the same config as the main domain
    "nextcloud.griha-yantra.duckdns.org" = let 
		  mainConfig = config.services.nginx.virtualHosts."nextcloud.griha-yantra.com";
		in {
      forceSSL = true;
      useACMEHost = "griha-yantra.duckdns.org";
			root = mainConfig.root;
			locations = mainConfig.locations;
			extraConfig = mainConfig.extraConfig;	
    };

    "nextcloud.griha-yantra.com" = {
      forceSSL = true;
      useACMEHost = "griha-yantra.com";
    };
  };

  services.nextcloud = {
    enable = true;
    package = pkgs.nextcloud31;

    hostName = "nextcloud.griha-yantra.com";
		https = true;
		settings = {
		  overwriteprotocol = "https";
			trusted_domains = [ "nextcloud.griha-yantra.duckdns.org" "akasha-nidhi.rove-adhara.ts.net" "100.112.12.55" ];
    };

    maxUploadSize = "5G";
		database.createLocally = true;
    config = {
		  dbtype = "pgsql";
      dbname = "nextcloud";
      dbuser = "nextcloud";
      dbhost = "/run/postgresql";
      adminuser = "admin";

		  adminpassFile = "/etc/nextcloud-admin-pass";
		};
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
