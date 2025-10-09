{ config, lib, pkgs, specialArgs, ... }: let
	grihaUrl = "griha-yantra.com";
	grihaSubdomain = subdomain: "https://${subdomain}.${grihaUrl}";
	grihaHost = port: "http://${specialArgs.myTailscaleIp}:${port}";
	
	subdomainUrl = subdomain: {
		href = "https://${subdomain}.${grihaUrl}";
		siteMonitor = "https://${subdomain}.${grihaUrl}";
	};
		
	secrets = config.sops.secrets;
	tskey = builtins.readFile secrets.tailscale-api-key.path;
	jellyfinKey = builtins.readFile secrets.jellyfin-api-key.path;
	in {
	services.homepage-dashboard = {
    enable = true;
		allowedHosts = lib.strings.concatStringsSep "," [ "${specialArgs.myTailscaleIp}:8082" ("homepage.${grihaUrl}") ("homepage.public.${grihaUrl}") ];

		widgets = [
      { greeting = { text_size = "md"; text = "Welcome back, Rishi"; }; }
      { search = { provider = "duckduckgo"; target = "_blank"; }; } 
			{ openmeteo = { latitude = "40"; longitude = "-74"; units = "metric"; cache = 1; }; }
      { datetime = {
	        text_size = "md";
	        format = {
	          timeStyle = "short";
	          dateStyle = "short";
	        };
			}; }
    ];

    settings = {
      headerStyle = "clean";
      layout = [
        { Services = { 
					header = false; 
					style = "row"; 
					columns = 4; 
					Media = { header = true; style = "row"; columns = 1; };
					Utility = { header = true; style = "row"; columns = 1; };
					Tools = { header = true; style = "row"; columns = 1; };
					Admin = { header = true; style = "row"; columns = 1; };
				}; }
				{ "Plain Service URLs" = { header = true; style = "row"; columns = 4; 
						initiallyCollapsed = true; }; }
        { "Syncthing URLs" = { header = true; style = "row"; columns = 2; initiallyCollapsed = true; }; }
      ];
    };

    services = [
      {
        Media = [
					{ Nextcloud = { icon = "nextcloud.svg"; } // subdomainUrl "nextcloud"; }
          { Immich = { icon = "immich.svg"; } // subdomainUrl "immich"; }
					{ SilverBullet = { icon = "silverbullet.png"; } // subdomainUrl "silverbullet"; }
					{
			      Jellyfin = {
						  icon = "jellyfin.svg";
				      widget = {
					      type = "jellyfin";
						    url = grihaHost "8096";
						    key = jellyfinKey;
								enableBlocks = true;
								enableNowPlaying = false;
					    };
						} // subdomainUrl "jellyfin";
					}
					{ Pinchflat = { icon = "pinchflat.png"; } // subdomainUrl "pinchflat"; }
					{ Komga = { icon = "komga.svg"; } // subdomainUrl "komga"; }
					{ Navidrome = { icon = "navidrome.svg"; } // subdomainUrl "navidrome"; }
					{ "Tiny Tiny RSS" = { icon = "tinytinyrss.png"; } // subdomainUrl "tt-rss"; }
        ];
      }
			{
				Utility = [
					{ "Vaultwarden" = { icon = "vaultwarden-light.svg"; } // subdomainUrl "vaultwarden"; }
					{ "Home Assistant" = { icon = "home-assistant.svg"; } // subdomainUrl "home-assistant"; }
					{ "Warracker" = { icon = "warracker.png"; } // subdomainUrl "warracker"; }
					{ "Karakeep" = { icon = "karakeep.png"; } // subdomainUrl "karakeep"; }
					{ "Paperless-ngx" = { icon = "paperless-ngx.svg"; } // subdomainUrl "paperless"; }
					{ "Zipline" = { icon = "zipline-light.svg"; } // subdomainUrl "zipline"; }
					{ "Jitsi Meet" = { icon = "jitsi-meet.svg"; } // subdomainUrl "jitsi"; }
					{ "Open WebUI" = { icon = "open-webui-light.svg"; } // subdomainUrl "open-webui"; }
				];
			}
      {
        Tools = [
					{ Excalidraw = { icon = "excalidraw.svg"; } // subdomainUrl "excalidraw"; }
					{ "OpenRegex" = { icon = "open-regex.png"; } // subdomainUrl "open-regex"; }
					{ "Stirling PDF" = { icon = "stirling-pdf.svg"; } // subdomainUrl "stirling-pdf"; }
          { CyberChef = { icon = "cyberchef.png"; } // subdomainUrl "cyberchef"; }
          { "IT Tools" = { icon = "it-tools-light.png"; } // subdomainUrl "it-tools"; }
          { ConvertX = { icon = "sh-convertx.png"; } // subdomainUrl "convertx"; }
        ];
      }
      {
        Admin = [
          { Grafana = { icon = "grafana.svg"; } // subdomainUrl "grafana"; }
          { Prometheus = { icon = "prometheus.svg"; } // subdomainUrl "prometheus"; }
					{ Scrutiny = { icon = "scrutiny-light.png"; } // subdomainUrl "scrutiny"; }
					{ Yacht = { icon = "sh-yacht.png"; } // subdomainUrl "yacht"; }
          { Glances = { icon = "glances-light.png"; } // subdomainUrl "glances"; }
        ];
      }
			{
		    "Plain Service URLs" = [
					{ "Jellyfin" = { icon = "jellyfin.svg"; href = grihaHost "8096"; }; }
					{ Nextcloud = { icon = "nextcloud.svg"; href = grihaHost "8082"; }; }
					{ Pinchflat = { icon = "pinchflat.png"; href = grihaHost "8945"; }; }
					{ Immich = { icon = "immich.svg"; href = grihaHost "2283"; }; }
					{ Komga = { icon = "komga.svg"; href = grihaHost "7900"; }; }
					{ Navidrome = { icon = "navidrome.svg"; href = grihaHost "4533"; }; }
					{ SilverBullet = { icon = "silverbullet.png"; href = grihaHost "3050"; }; }
					{ Vaultwarden = { icon = "vaultwarden-light.svg"; href = grihaHost "8010"; }; }
					{ "Home Assistant" = { icon = "home-assistant.svg"; href = grihaHost "8123"; }; }
					{ "Warracker" = { icon = "warracker.png"; href = grihaHost "8005"; }; }
					{ "Karakeep" = { icon = "karakeep.png"; href = grihaHost "3000"; }; }
					{ "Paperless-ngx" = { icon = "paperless-ngx.svg"; href = grihaHost "28981"; }; }
					{ "Zipline" = { icon = "zipline-light.svg"; href = grihaHost "8050"; }; }
					{ "Open WebUI" = { icon = "open-webui-light.svg"; href = grihaHost "8090"; }; }
					{ Excalidraw = { icon = "excalidraw.svg"; href = grihaHost "5000"; }; }
					{ "OpenRegex" = { icon = "open-regex.png"; href = grihaHost "8060"; }; }
					{ "Stirling PDF" = { icon = "stirling-pdf.svg"; href = grihaHost "8020"; }; }
					{ CyberChef = { icon = "cyberchef.png"; href = grihaHost "8100"; }; }
					{ "IT Tools" = { icon = "it-tools-light.png"; href = grihaHost "8110"; }; }
					{ ConvertX = { icon = "sh-convertx.png"; href = grihaHost "8130"; }; }
					{ Scrutiny = { icon = "scrutiny-light.png"; href = grihaHost "8120"; }; }
					{ Yacht = { icon = "sh-yacht.png"; href = grihaHost "8001"; }; }   
					{ Glances = { icon = "glances-light.png"; href = grihaHost "61208"; }; }
					{ Grafana = { icon = "grafana.svg"; href = grihaHost "7000"; }; }
					{ Prometheus = { icon = "prometheus.svg"; href = grihaHost "7100"; }; }
			  ];
			}
      {
        "Syncthing URLs" = [
          { "akasha-nidhi" = { icon = "syncthing.svg"; href = "http://100.112.12.55:8384"; }; }
          { "vikshepa-shakti" = { icon = "syncthing.svg"; href = "http://100.102.114.43:8384"; }; }
        ];
      }
    ];

    bookmarks = [
		  {
			  Developer = [
            { nixos-config = [{ href = "https://codeberg.org/mystic-neutron/nixos-config"; icon = "codeberg.svg"; }]; }
            { Github = [{ href = "https://github.com/"; icon = "github.svg"; }]; }
        ];
      }
      {
				Quick = [
				  { "Proton Mail" = [{ href = "https://mail.proton.me"; icon = "proton-mail.svg"; }]; }
				  { Gmail = [{ href = "https://mail.google.com"; icon = "gmail.svg"; }]; }
				];	
			}
			{
			  Admin = [
				  { Tailscale = [{ href = "https://login.tailscale.com"; icon = "tailscale.svg"; }]; }
					{ DuckDNS = [{ href = "https://www.duckdns.org"; icon = "duckdns.svg"; }]; }
			  ];
			}
		];
  };
}
