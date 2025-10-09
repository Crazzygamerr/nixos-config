{ pkgs, specialArgs, ... }: let
  baseUrl = "griha-yantra.com";
	#duckUrl = "griha-yantra.duckdns.org";
	
	subdomainPortMapping = {
		immich = 2283;
		karakeep = 3000;
		silverbullet = 3050;
		navidrome = 4533;
		excalidraw = 5000;
		grafana = 7000;
		prometheus = 7100;
		komga = 7900;
		pdfding = 8000;
		yacht = 8001;
		warracker = 8005;
		vaultwarden = 8010;
		stirling-pdf = 8020;
		zipline = 8050;
		open-regex = 8060;
		homepage = 8082; # Homepage Dashboard
		open-webui = 8090;
		cyberchef = 8100;
		it-tools = 8110;
		scrutiny = 8120;
		home-assistant = 8123;
		convertx = 8130;
		pinchflat = 8945;
		paperless = 28981;
		glances = 61208;
	};
	
	subdomainToUrl = subdomain: "${subdomain}.${baseUrl}";
	
	reverseProxyCommon = url: port: {
		forceSSL = true;
		useACMEHost = url;
		locations."/" = {
		  recommendedProxySettings = true;
		  proxyPass = "http://100.112.12.55:" + toString(port);
		};	
	};
	
	virtualHostsConfig = builtins.foldl' (acc: key: acc // {
		"${key}.${baseUrl}" = reverseProxyCommon baseUrl subdomainPortMapping."${key}";
		#"${key}.${duckUrl}" = reverseProxyCommon duckUrl subdomainPortMapping."${key}";
	}) {} (builtins.attrNames subdomainPortMapping);
	
	jellyfinCommonConfig = {
		locations."/" = { 
			proxyPass = "http://${specialArgs.myTailscaleIp}:8096/";
			extraConfig = "proxy_buffering off;";
		};	
		locations."/socket" = {
			proxyPass = "http://${specialArgs.myTailscaleIp}:8096/";
			proxyWebsockets = true;
		};	
	};
in {
  services.nginx = {
    enable = true;

    # Use recommended settings
    recommendedGzipSettings = true;
    recommendedOptimisation = true;
    recommendedProxySettings = true;
    recommendedTlsSettings = true;

    # Only allow PFS-enabled ciphers with AES256
    sslCiphers = "AES256+EECDH:AES256+EDH:!aNULL";

		clientMaxBodySize = "20m";
    
    appendHttpConfig = ''
      # Add HSTS header with preloading to HTTPS requests.
      # Adding this header to HTTP requests is discouraged
      map $scheme $hsts_header {
          https   "max-age=31536000; includeSubdomains; preload";
      }
      add_header Strict-Transport-Security $hsts_header;

      # Enable CSP for your services.
      #add_header Content-Security-Policy "script-src 'self'; object-src 'none'; base-uri 'none';" always;

      # Minimize information leaked to other domains
      add_header 'Referrer-Policy' 'origin-when-cross-origin';

      # Disable embedding as a frame
      add_header X-Frame-Options DENY;

      # Prevent injection of code in other mime types (XSS Attacks)
      add_header X-Content-Type-Options nosniff;

      # This might create errors
      proxy_cookie_path / "/; secure; HttpOnly; SameSite=strict";
    '';

    # Add any further config to match your needs, e.g.:
    virtualHosts = pkgs.lib.recursiveUpdate virtualHostsConfig {
		
			# Since griha-yantra.com points to the website, the dash is moved to a subdomain

			# Set homepage-dashboard as the default handler if none of the servers match 
			"homepage.${baseUrl}" = { default = true; };

			# Let the duckUrl point to homepage-dashboard
			#"${duckUrl}" =  reverseProxyCommon baseUrl 8082;

			# Home assistant needs the websocket proxy to work properly	
			"home-assistant.${baseUrl}".locations."/".proxyWebsockets = true;
			#"home-assistant.${duckUrl}".locations."/".proxyWebsockets = true;
			
			# Additional config for jellyfin stats to work
			"jellyfin.${baseUrl}" =  reverseProxyCommon baseUrl 8096 // jellyfinCommonConfig;
			#"jellyfin.${duckUrl}" =  reverseProxyCommon duckUrl 8096 // jellyfinCommonConfig;

		};
  };
}
