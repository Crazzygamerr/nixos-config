{ config, ... }: {
  security.acme = {
    acceptTerms = true;
    defaults = {
		  email = "rishi_subra@proton.me";
			dnsResolver = "1.1.1.1";
		};	

    certs."griha-yantra.duckdns.org" = {
      extraDomainNames = [ "*.griha-yantra.duckdns.org" ];
      dnsProvider = "duckdns";
      credentialFiles = {
			  "DUCKDNS_TOKEN_FILE" = config.home-manager.users.rishi.sops.secrets.duckdns_token.path;
			};	
    };

    certs."griha-yantra.com" = {
      domain = "*.griha-yantra.com";
      dnsProvider = "cloudflare";
      credentialFiles = {
			  "CF_DNS_API_TOKEN_FILE" = config.home-manager.users.rishi.sops.secrets.cloudflare_token.path;
			};	
		};

  };

  users.users.nginx.extraGroups = [ "acme" ];
}
