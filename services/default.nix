{ config, pkgs, ... }: let
  mediaDir = "/srv/media";
  baseUrl = "griha-yantra.duckdns.org";
	subdomainUrl = subdomain: "${subdomain}.${baseUrl}";
	tailscaleIP = "100.112.12.55";
in { 
  disabledModules = [ "services/web-apps/dashy.nix" ];
  imports = [ 
		./nginx.nix
		./homepage-dashboard.nix
		./jellyfin.nix
		./nextcloud.nix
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

		grafana = {
		  enable = true;
			settings.server = {
			  http_port = 7000;
				http_addr = "100.112.12.55";
			};
		};	

		prometheus = {
		  enable = true;
      port = 7100;
      exporters = {
        node = {
          enable = true;
          enabledCollectors = [ "systemd" ];
          port = 7101;
        };
      };
			scrapeConfigs = [
        {
          job_name = "adbhuta";
          static_configs = [{
            targets = [ "127.0.0.1:${toString config.services.prometheus.exporters.node.port}" ];
          }];
        }
      ];
    };
	};
  
}
