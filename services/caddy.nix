{ ... }:
let
  domain = "griha-yantra.duckdns.org";
  griha-yantra-path = "/var/lib/acme/${domain}";
	reverseProxyBase = port: ''
		reverse_proxy http://localhost:${builtins.toString port}
		
		tls ${griha-yantra-path}/cert.pem ${griha-yantra-path}/key.pem {
			protocols tls1.3
		}
	'';
in {
  services.caddy = {
	  enable = true; 
		
		virtualHosts."${domain}".extraConfig = reverseProxyBase 8082;

    virtualHosts."jellyfin.${domain}".extraConfig = reverseProxyBase 8096;
		
		# virtualHosts."nextcloud.${domain}".extraConfig = reverseProxyBase 
		
		virtualHosts."pinchflat.${domain}".extraConfig = reverseProxyBase 8945;
		
		virtualHosts."immich.${domain}".extraConfig = reverseProxyBase 2283;
		
		virtualHosts."pdfding.${domain}".extraConfig = reverseProxyBase 8000;
		
		virtualHosts."stirling-pdf.${domain}".extraConfig = reverseProxyBase 8080;
		
		virtualHosts."silverbullet.${domain}".extraConfig = reverseProxyBase 3000;
		
		virtualHosts."cyberchef.${domain}".extraConfig = reverseProxyBase 8100;
		
		virtualHosts."it-tools.${domain}".extraConfig = reverseProxyBase 8110;
		
		virtualHosts."glances.${domain}".extraConfig = reverseProxyBase 61208;
  };
}
