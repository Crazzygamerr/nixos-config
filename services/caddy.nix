{ ... }:
let
  domain = "griha-yantra.duckdns.org";
  path = "/var/lib/acme/${domain}";

	subdomainToUrl = subdomain: "${subdomain}.${domain}";

  subdomainPortMapping = {
	  jellyfin = 8096;
		# "nextcloud" = 8082;
		pinchflat = 8945;
		immich = 2283;
		pdfding = 8000;
		freshrss = 8150; 
		open-webui = 8090;
		stirling-pdf = 8080;
		silverbullet = 3000;
		cyberchef = 8100;
		it-tools = 8110;
		beszel = 9210;
		scrutiny = 8120;
		convertx = 8130;
		yacht = 8001;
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
	
  };
}
