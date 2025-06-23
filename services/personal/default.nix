{ config, pkgs, ... }: let
  mediaDir = "/srv/media";
  baseUrl = "griha-yantra.duckdns.org";
	subdomainUrl = subdomain: "${subdomain}.${baseUrl}";
	tailscaleIP = "100.112.12.55";
in { 
  disabledModules = [ "services/web-apps/dashy.nix" ];
  imports = [ 
		../common
		./acme.nix
		./home-assistant.nix
		./homepage-dashboard.nix
		./grafana.nix
		./jellyfin.nix
		./minecraft.nix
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
			host = "100.112.12.55";
		};

		clamav = {
		  daemon.enable = true;
			updater.enable = true;
		};	

		# pingvin-share = {
	  #   enable = true;
		# 	hostname = "pingvin.griha-yantra.com";
	  #   frontend.port = 3030;
		#   backend.port = 8070;
	  # };
		
		komga = {
			enable = true;
			group = "media";
			settings = {
				server.port = 7900;
      };
		};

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
		
		meilisearch = {
			package = pkgs.meilisearch;
		};
		karakeep = {
			enable = true;
			meilisearch.enable = true;
			browser.enable = true;
		};

	};
  
}
