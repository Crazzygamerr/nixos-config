{ ... }:
let
  domain = "griha-yantra.duckdns.org";
  path = "/var/lib/acme/${domain}";

	subdomainToUrl = subdomain: "${subdomain}.${domain}";

  subdomainPortMapping = {
		immich = 2283;
		silverbullet = 3000;
		grafana = 7000;
		prometheus = 7100;
		pdfding = 8000;
		yacht = 8001;
		stirling-pdf = 8080;
		# "nextcloud" = 8082;
		open-webui = 8090;
	  jellyfin = 8096;
		cyberchef = 8100;
		it-tools = 8110;
		scrutiny = 8120;
		convertx = 8130;
		freshrss = 8150; 
		pinchflat = 8945;
		beszel = 9210;
		glances = 61208;
	};

	reverseProxyBase = port: ''
		reverse_proxy http://100.112.12.55:${builtins.toString port}
		
		tls ${path}/cert.pem ${path}/key.pem {
			protocols tls1.3
		}
	'';
	
	virtualHostsConfig = builtins.foldl' (acc: key: acc // {
		"${subdomainToUrl key}".extraConfig = reverseProxyBase subdomainPortMapping."${key}";
	}) {} (builtins.attrNames subdomainPortMapping);

in {
  services.caddy = {
	  enable = true; 

		virtualHosts = virtualHostsConfig // {
			"${domain}".extraConfig = reverseProxyBase 8082;			
		};

    # TODO: Add once updated to 2.9.x
		#globalConfig = ''
	    #metrics
		#'';
	
  };
}
