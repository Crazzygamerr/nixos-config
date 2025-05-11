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
		./homepage-dashboard.nix
		./grafana.nix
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

		pingvin-share = {
	    enable = true;
	    frontend.port = 3030;
		  backend.port = 8070;
	  };

		home-assistant = {
      enable = true;
			extraPackages = python3Packages: with python3Packages; [
        # postgresql support
        gtts 
      ];
			extraComponents = [ "default_config" "met" "esphome" "mobile_app" "analytics" "tplink" ];
			config = {
			  http = {
				  use_x_forwarded_for = true;
					server_host = [ tailscaleIP ];
				  trusted_proxies = [ tailscaleIP ];
				};
			  homeassistant = {
				  unit_system = "metric";
				  time_zone = "America/New_York";
					temperature_unit = "C";
					name = "Home";
					latitude = 40.719074;
					longitude = -74.050552;
				};
				mobile_app = {};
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

	};
  
}
