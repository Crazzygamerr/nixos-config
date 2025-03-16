{ ... }:
let
  griha-yantra-domain = "griha-yantra.duckdns.org";
  griha-yantra-path = "/var/lib/acme/${griha-yantra-domain}";
in {
  services.caddy = {
	  enable = true; 

    virtualHosts."jellyfin.${griha-yantra-domain}".extraConfig = ''
      reverse_proxy http://localhost:8096
      
      tls ${griha-yantra-path}/cert.pem ${griha-yantra-path}/key.pem {
        protocols tls1.3
      }
    '';
  };
}
