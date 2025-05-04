{ config, ... }: {
  security.acme = {
    acceptTerms = true;
    defaults = {
      email = "rishi_subra@proton.me";
			dnsResolver = "1.1.1.1";
		};	

    certs."ranga-yantra.duckdns.org" = {
      domain = "ranga-yantra.duckdns.org";
      extraDomainNames = [ "*.ranga-yantra.duckdns.org" ];
      dnsProvider = "duckdns";
      dnsPropagationCheck = true;
      credentialFiles = {
			  "DUCKDNS_TOKEN_FILE" = config.home-manager.users.rishi.sops.secrets.duckdns_token.path;
			};	
    };
  };

  users.users.nginx.extraGroups = [ "acme" ];
}
