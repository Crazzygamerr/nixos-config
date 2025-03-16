{ ... }:
let
  domain = "griha-yantra.duckdns.org";
  path = "/var/lib/acme/${domain}";

  subdomainPortMapping = {
	  "jellyfin" = 8096;
		# "nextcloud" = 8082;
		"pinchflat" = 8945;
		"immich" = 2283;
		"pdfding" = 8000;
		"stirling-pdf" = 8080;
		"silverbullet" = 3000;
		"cyberchef" = 8100;
		"it-tools" = 8110;
		"glances" = 61208;
	};

	reverseProxyBase = port: ''
		reverse_proxy http://100.112.12.55:${builtins.toString port}
		
		tls ${path}/cert.pem ${path}/key.pem {
			protocols tls1.3
		}
	'';

in {
  services.caddy = {
	  enable = true; 
		
		virtualHosts."${domain}".extraConfig = reverseProxyBase 8082;

		virtualHosts = builtins.mapAttrs ( subdomain: port: {
				"${subdomain}.${domain}".extraConfig = reverseProxyBase port;
			}
		) subdomainPortMapping;
	
  };
}
