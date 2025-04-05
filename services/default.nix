{ config, pkgs, ... }: let
  mediaDir = "/srv/media";
  baseUrl = "griha-yantra.duckdns.org";
	subdomainUrl = subdomain: "${subdomain}.${baseUrl}";
	tailscaleIP = "100.112.12.55";
in { 
  disabledModules = [ "services/web-apps/dashy.nix" ];
  imports = [ 
		./homepage-dashboard.nix
		./jellyfin.nix
		./monitoring
		./nextcloud.nix
		./nginx.nix
		./postgresql.nix
  ];

	users.groups.media.members = [ "jellyfin" "pinchflat" ];
	
  services = {

    stirling-pdf.enable = true;

		scrutiny = {
		  enable = true;
			collector.enable = true;
			settings.web.listen = {
			  port = 8120;
			  host = tailscaleIP;
			};
		};	

	  immich = {
	    enable = true;
		  host = tailscaleIP;
    };
   
    glances = {
      enable = true;
      extraArgs = [ "--webserver" ];     
    };

    ollama = {
		  enable = true;
			host = "0.0.0.0";
		};

		clamav = {
		  daemon.enable = true;
			updater.enable = true;
		};	

		# Headers set in nginx.extraConfig are being dropped, might need to make a derivation		
		#onlyoffice = {
		  #enable = true;
			#port = 8050;
			#hostname = "localhost";
		#};		

		open-webui = {
      enable = true;
			port = 8090;
			host = tailscaleIP;
      environment = {
        ANONYMIZED_TELEMETRY = "False";
        DO_NOT_TRACK = "True";
        SCARF_NO_ANALYTICS = "True";
        OLLAMA_API_BASE_URL = "http://${tailscaleIP}:11434/api";
        OLLAMA_BASE_URL = "http://${tailscaleIP}:11434";
      };
    };

	};
  
}
