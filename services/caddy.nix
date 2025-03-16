{ ... }:
let
  griha-yantra-domain = "griha-yantra.duckdns.org";
  griha-yantra-path = "/var/lib/acme/${griha-yantra-domain}";
	reverseProxyBase = port: ''
		reverse_proxy http://localhost:${port}
		
		tls domain/cert.pem domain/key.pem {
			protocols tls1.3
		}
	'';
in {
  services.caddy = {
	  enable = true; 
		
		virtualHosts."${griha-yantra-domain}".extraConfig = reverseProxyBase 8082;

    virtualHosts."jellyfin.${griha-yantra-domain}".extraConfig = reverseProxyBase 8096;
		
		# virtualHosts."nextcloud.${griha-yantra-domain}".extraConfig = reverseProxyBase 
		
		virtualHosts."pinchflat.${griha-yantra-domain}".extraConfig = reverseProxyBase 8945;
		
		virtualHosts."immich.${griha-yantra-domain}".extraConfig = reverseProxyBase 2283;
		
		virtualHosts."pdfding.${griha-yantra-domain}".extraConfig = reverseProxyBase 8000;
		
		virtualHosts."stirling-pdf.${griha-yantra-domain}".extraConfig = reverseProxyBase 8080;
		
		virtualHosts."silverbullet.${griha-yantra-domain}".extraConfig = reverseProxyBase 3000;
		
		virtualHosts."cyberchef.${griha-yantra-domain}".extraConfig = reverseProxyBase 8100;
		
		virtualHosts."it-tools.${griha-yantra-domain}".extraConfig = reverseProxyBase 8110;
		
		virtualHosts."glances.${griha-yantra-domain}".extraConfig = reverseProxyBase 61208;
  };
}
