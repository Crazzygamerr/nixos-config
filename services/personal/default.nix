{ config, pkgs, specialArgs, ... }: let
  mediaDir = "/srv/media";
  baseUrl = "griha-yantra.com";
	subdomainUrl = subdomain: "${subdomain}.${baseUrl}";
	
	secrets = config.sops.secrets;
in { 
  disabledModules = [ "services/web-apps/dashy.nix" ];
  imports = [ 
		../common
		./acme.nix
		./home-assistant.nix
		./homepage-dashboard.nix
		./grafana.nix
		./jellyfin.nix
		./jitsi-meet.nix
		./minecraft.nix
		./nextcloud.nix
		./nginx.nix
		./postgresql.nix
  ];

	users.groups.media.members = [ "rishi" "jellyfin" "pinchflat" "syncthing" "navidrome" "komga" ];
	
  services = {

    stirling-pdf = { 
			enable = true;
			environment = {
				SERVER_PORT = 8020;
			};
		};

		scrutiny = {
		  enable = true;
			collector.enable = true;
			settings.web.listen = {
			  port = 8120;
			  host = specialArgs.myTailscaleIp;
			};
		};	

		foldingathome = {
			package = pkgs.unstable.fahclient;
			enable = true;
			user = "Rishi_B";
			extraArgs = [
				"--http-addresses=${specialArgs.myTailscaleIp}:7396"
        "--allow=100.98.192.46 100.101.115.11"
        "--machine-name=${config.networking.hostName}"
				"--account-token=Fr0-8Fr1rFZ_1rFZGXjC5GXjelhPdelhF09FJF09WDY"
        # "--account-token=${builtins.readFile secrets.fah-account-token.path}"
      ];
		};		

	  immich = {
			package = pkgs.unstable.immich;
	    enable = true;
		  host = specialArgs.myTailscaleIp;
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

		komga = {
			enable = true;
			group = "media";
			settings = {
				server.port = 7900;
      };
		};
		
		navidrome = {
			enable = true;
			settings = {
				Address = specialArgs.myTailscaleIp;
				Port = 4533;
				MusicFolder = "/srv/Music";
			};
		};

		nginx.virtualHosts."tt-rss.griha-yantra.com" = {
			forceSSL = true;
			useACMEHost = "griha-yantra.com";
		};
		tt-rss = {
			enable = true;
			selfUrlPath = "https://${subdomainUrl "tt-rss"}";
			virtualHost = "${subdomainUrl "tt-rss"}";
		};

		open-webui = {
      enable = true;
			port = 8090;
			host = specialArgs.myTailscaleIp;
      environment = {
        ANONYMIZED_TELEMETRY = "False";
        DO_NOT_TRACK = "True";
        SCARF_NO_ANALYTICS = "True";
        OLLAMA_API_BASE_URL = "http://${specialArgs.myTailscaleIp}:11434/api";
        OLLAMA_BASE_URL = "http://${specialArgs.myTailscaleIp}:11434";
      };
    };
		
		meilisearch = {
			package = pkgs.meilisearch;
		};
		karakeep = {
			enable = true;
			meilisearch.enable = true;
			browser.enable = true;
			extraEnvironment = {
				CRAWLER_VIDEO_DOWNLOAD = "true";
				CRAWLER_FULL_PAGE_ARCHIVE = "true";
			};
		};
		
		paperless = {
			enable = true;
			database.createLocally = true;
			address = specialArgs.myTailscaleIp;
			passwordFile = secrets.paperless-admin-pass.path;
			settings = {
				PAPERLESS_URL = "https://paperless.griha-yantra.com";
				PAPERLESS_TRUSTED_PROXIES = specialArgs.myTailscaleIp;
			};
		};
		
		vaultwarden = {
			enable = true;
			# DB Backend is sqlite - automatic backup and I'm not expecting many users
			config = {
				DOMAIN = "https://vaultwarden.griha-yantra.com";
				ROCKET_ADDRESS = specialArgs.myTailscaleIp;
				ROCKET_PORT = 8010;
			};
		};
		
		zipline = {
		  enable = true;
			settings = {
			  CORE_PORT = 8050;
				CORE_HOSTNAME = specialArgs.myTailscaleIp;
				CORE_SECRET = builtins.readFile secrets.zipline-secret.path;
				CORE_DEFAULT_DOMAIN = "zipline.griha-yantra.com";
			};	
		};

	};
  
}
