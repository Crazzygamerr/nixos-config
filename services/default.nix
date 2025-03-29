{ config, pkgs, ... }: let
  mediaDir = "/srv/media";
  baseUrl = "griha-yantra.duckdns.org";
	subdomainUrl = subdomain: "${subdomain}.${baseUrl}";
	tailscaleIP = "100.112.12.55";
in { 
  disabledModules = [ "services/web-apps/dashy.nix" ];
  imports = [ 
		./caddy.nix
		./homepage-dashboard.nix
		./jellyfin.nix
		./nextcloud.nix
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

	# services.dashy = {
  #   enable = true;
	# 	imageTag = "release-3.1.1";
  #   extraOptions = [
  #     "-p"
	# 		"8081:80"
  #   ];
  #   settings = {
	#     appConfig = {
	# 	    cssThemes = [
	# 		    "example-theme-1"
	# 		    "example-theme-2"
	# 	    ];
	# 	    enableFontAwesome = true;
	# 	    fontAwesomeKey = "e9076c7025";
	# 	    theme = "thebe";
	#     };
	#     pageInfo = {
	# 	    description = "My Awesome Dashboard";
	# 	    navLinks = [
	# 		    {
	# 			    path = "/";
	# 			    title = "Home";
	# 		    }
	# 		    {
	# 			    path = "https://example.com";
	# 			    title = "Example 1";
	# 		    }
	# 		    {
	# 			    path = "https://example.com";
	# 			    title = "Example 2";
	# 		    }
	# 	    ];
	# 	    title = "Dashy";
	#     };
	#     sections = [
	# 	    {
	# 		    displayData = {
	# 			    collapsed = true;
	# 			    cols = 2;
	# 			    customStyles = "border: 2px dashed red;";
	# 			    itemSize = "large";
	# 		    };
	# 		    items = [
	# 			    {
	# 				    backgroundColor = "#0079ff";
	# 				    color = "#00ffc9";
	# 				    description = "Source code and documentation on GitHub";
	# 				    icon = "fab fa-github";
	# 				    target = "sametab";
	# 				    title = "Source";
	# 				    url = "https://github.com/Lissy93/dashy";
	# 			    }
	# 			    {
	# 				    description = "View currently open issues, or raise a new one";
	# 				    icon = "fas fa-bug";
	# 				    title = "Issues";
	# 				    url = "https://github.com/Lissy93/dashy/issues";
	# 			    }
	# 			    {
	# 				    description = "Live Demo #1";
	# 				    icon = "fas fa-rocket";
	# 				    target = "iframe";
	# 				    title = "Demo 1";
	# 				    url = "https://dashy-demo-1.as93.net";
	# 			    }
	# 			    {
	# 				    description = "Live Demo #2";
	# 				    icon = "favicon";
	# 				    target = "newtab";
	# 				    title = "Demo 2";
	# 				    url = "https://dashy-demo-2.as93.net";
	# 			    }
	# 		    ];
	# 		    name = "Getting Started";
	# 	    }
	#     ];
  #   };
	# };

  
}
