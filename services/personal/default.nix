{ config, pkgs, specialArgs, ... }: let
  mediaDir = "/srv/media";
  baseUrl = "griha-yantra.com";
	subdomainUrl = subdomain: "${subdomain}.${baseUrl}";
	
	secrets = config.sops.secrets;
in {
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
			enable = false;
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
			enable = true;
			user = "Rishi_B";
			extraArgs = [
				"--http-addresses=${specialArgs.myTailscaleIp}:7396"
        "--allow=100.98.192.46 100.101.115.11"
        "--machine-name=${config.networking.hostName}"
        #"--account-token=${secrets.fah.token}"
      ];
		};		
		
		newt = {
			enable = true;
			environmentFile = "/run/secrets/rendered/newt.env";
			settings = {
        endpoint = "https://pangolin.public.griha-yantra.com";
			};
		};

	  immich = {
			package = pkgs.unstable.immich;
	    enable = true;
		  host = specialArgs.myTailscaleIp;
    };
		
		libretranslate = {
			enable = true;
			updateModels = true;
			port = 5010;
			host = specialArgs.myTailscaleIp;
		};
   
    glances = {
      enable = true;
      extraArgs = [ "--webserver" ];     
    };

    ollama = {
		  enable = true;
			host = specialArgs.myTailscaleIp;
		};

		clamav = {
		  daemon.enable = true;
			updater.enable = true;
		};	
		
		teamspeak3.enable = true;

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
		
		meilisearch = {
			package = pkgs.meilisearch;
		};
		karakeep = {
			enable = true;
			meilisearch.enable = true;
			browser.enable = true;
			extraEnvironment = {
				DISABLE_SIGNUPS = "true";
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
