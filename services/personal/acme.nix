{ config, ... }: {
  security.acme = {
    acceptTerms = true;
    defaults = {
		  email = "rishi.securely514@passmail.net";
			dnsResolver = "1.1.1.1";
		};	

    #certs."griha-yantra.duckdns.org" = {
      #extraDomainNames = [ "*.griha-yantra.duckdns.org" ];
      #dnsProvider = "duckdns";
      #credentialFiles = {
			  #"DUCKDNS_TOKEN_FILE" = config.sops.secrets.duckdns_token.path;
			#};	
    #};

    certs."griha-yantra.com" = {
      domain = "*.griha-yantra.com";
      dnsProvider = "cloudflare";
      credentialFiles = {
			  "CF_DNS_API_TOKEN_FILE" = config.sops.secrets.cloudflare_token.path;
			};	
		};
		
		certs."ts.griha-yantra.com" = {
      domain = "*.ts.griha-yantra.com";
      dnsProvider = "cloudflare";
      credentialFiles = {
			  "CF_DNS_API_TOKEN_FILE" = config.sops.secrets.cloudflare_token.path;
			};	
		};

  };

  users.users.nginx.extraGroups = [ "acme" ];
}
