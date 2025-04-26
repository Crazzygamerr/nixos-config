{ ... }: let
  baseUrl = "griha-yantra.duckdns.org";
	
	subdomainPortMapping = {
		immich = 2283;
		silverbullet = 3000;
		pingvin = 3030;
		grafana = 7000;
		prometheus = 7100;
		pdfding = 8000;
		yacht = 8001;
		stirling-pdf = 8080;
		# "nextcloud" = 8082;
		open-webui = 8090;
		cyberchef = 8100;
		it-tools = 8110;
		scrutiny = 8120;
		home-assistant = 8123;
		convertx = 8130;
		pinchflat = 8945;
		glances = 61208;
	};
	
	subdomainToUrl = subdomain: "${subdomain}.${baseUrl}";
	
	reverseProxyBase = port: {
		forceSSL = true;
		useACMEHost = baseUrl;
		locations."/".proxyPass = "http://100.112.12.55:" + toString(port) + "/";
	};
	
	virtualHostsConfig = builtins.foldl' (acc: key: acc // {
		"${key}.${baseUrl}" = reverseProxyBase subdomainPortMapping."${key}";
		"${key}.${baseUrl}" = reverseProxyBase subdomainPortMapping."${key}";
	}) {} (builtins.attrNames subdomainPortMapping);
	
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
    virtualHosts = virtualHostsConfig // {
		
			"griha-yantra.duckdns.org" =  reverseProxyBase 8082 // { default = true; };

			"jellyfin.griha-yantra.duckdns.org" =  reverseProxyBase 8096 // { 
				locations."/" = { 
				  proxyPass = "http://100.112.12.55:8096/";
				  extraConfig = "proxy_buffering off;";
				};	
				locations."/socket" = {
				  proxyPass = "http://100.112.12.55:8096/";
					proxyWebsockets = true;
				};	
      };
		};
  };
}
