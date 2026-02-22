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

  services.nginx.virtualHosts = {
    "nextcloud.ts.griha-yantra.com" = {
      forceSSL = true;
      useACMEHost = "ts.griha-yantra.com";
    };
  };

  services.nextcloud = {
    enable = true;
    package = pkgs.nextcloud32;

    hostName = "nextcloud.ts.griha-yantra.com";
		https = true;
		settings = {
		  overwriteprotocol = "https";
			trusted_domains = [ "akasha-nidhi.rove-adhara.ts.net" ];
			
			mail_domain = "mail.griha-yantra.com";
			mail_from_address = "no-reply-nextcloud";
			mail_smtphost = "smtp.resend.com";
			mail_smtpport = 587;
			mail_smtpauth = true;
			mail_smtpname = "resend";
    };
		secrets = {
			mail_smtppassword = config.sops.secrets.resend-api-key.path;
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
