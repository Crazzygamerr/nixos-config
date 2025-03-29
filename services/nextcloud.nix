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

  services.nginx = {
	  recommendedProxySettings = true;
    recommendedTlsSettings = true;
	  virtualHosts = {
      "nextcloud.griha-yantra.duckdns.org" = {
        forceSSL = true;
        useACMEHost = "griha-yantra.duckdns.org";
      };
			"griha-yantra.duckdns.org" =  {
         useACMEHost = "griha-yantra.duckdns.org";
         forceSSL = true;
         locations."/" = {
           proxyPass = "http://100.112.12.55:8082";
           proxyWebsockets = true; # needed if you need to use WebSocket
           extraConfig =
             # required when the target is also TLS server with multiple hosts
             "proxy_ssl_server_name on;" +
             # required when the server wants to use HTTP Authentication
             "proxy_pass_header Authorization;"
             ;
         };
       };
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
