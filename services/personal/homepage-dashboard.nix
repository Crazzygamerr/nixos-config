{ config, lib, pkgs, specialArgs, ... }: let
	grihaUrl = "griha-yantra.com";
	grihaSubdomain = subdomain: "https://${subdomain}.${grihaUrl}";
	grihaHost = port: "http://${specialArgs.myTailscaleIp}:${port}";
		
	secrets = config.sops.secrets;
	tskey = builtins.readFile secrets.tailscale-api-key.path;
	jellyfinKey = builtins.readFile secrets.jellyfin-api-key.path;
	in {
	services.homepage-dashboard = {
    enable = true;
		allowedHosts = lib.strings.concatStringsSep "," [ "${specialArgs.myTailscaleIp}:8082" ("homepage.${grihaUrl}") ];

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
					{ Nextcloud = { icon = "nextcloud.svg";	href = grihaSubdomain "nextcloud"; }; }
          { Immich = { icon = "immich.svg"; href = grihaSubdomain "immich"; }; }
					{ SilverBullet = { icon = "silverbullet.png"; href = grihaSubdomain "silverbullet"; }; }
					{
			      Jellyfin = {
						  icon = "jellyfin.svg";
						  href = grihaSubdomain "jellyfin";
				      widget = {
					      type = "jellyfin";
						    url = grihaHost "8096";
						    key = jellyfinKey;
								enableBlocks = true;
								enableNowPlaying = false;
					    };
						};
					}
					{ Pinchflat = { icon = "pinchflat.png"; href = grihaSubdomain "pinchflat"; }; }
					{ Komga = { icon = "komga.svg"; href = grihaSubdomain "komga"; }; }
        ];
      }
			{
				Utility = [
					{ "Vaultwarden" = { icon = "vaultwarden-light.svg"; href = grihaSubdomain "vaultwarden"; }; }
					{ "Home Assistant" = { icon = "home-assistant.svg"; href = grihaSubdomain "home-assistant"; }; }
					{ "Warracker" = { icon = "warracker.png"; href = grihaSubdomain "warracker"; }; }
					{ "Karakeep" = { icon = "karakeep.png"; href = grihaSubdomain "karakeep"; }; }
					{ "Paperless-ngx" = { icon = "paperless-ngx.svg"; href = grihaSubdomain "paperless"; }; }
					{ "Zipline" = { icon = "zipline-light.svg"; href = grihaSubdomain "zipline"; }; }
					{ "Jitsi Meet" = { icon = "jitsi-meet.svg"; href = grihaSubdomain "jitsi"; }; }
					{ "Open WebUI" = { icon = "open-webui-light.svg"; href = grihaSubdomain "open-webui"; }; } 
					{ PdfDing = { icon = "pdfding-light.svg"; href = grihaSubdomain "pdfding"; }; }
				];
			}
      {
        Tools = [
					{ Excalidraw = { icon = "excalidraw.svg"; href = grihaSubdomain "excalidraw"; }; }
					{ "OpenRegex" = { icon = "open-regex.png"; href = grihaSubdomain "open-regex"; }; }
					{ "Stirling PDF" = { icon = "stirling-pdf.svg"; href = grihaSubdomain "stirling-pdf"; }; }
          { CyberChef = { icon = "cyberchef.png"; href = grihaSubdomain "cyberchef"; }; }
          { "IT Tools" = { icon = "it-tools-light.png"; href = grihaSubdomain "it-tools"; }; }
          { ConvertX = { icon = "sh-convertx.png"; href = grihaSubdomain "convertx"; }; }
        ];
      }
      {
        Admin = [
          { Grafana = { icon = "grafana.svg"; href = grihaSubdomain "grafana"; }; }
          { Prometheus = { icon = "prometheus.svg"; href = grihaSubdomain "prometheus"; }; }
					{ Scrutiny = { icon = "scrutiny-light.png"; href = grihaSubdomain "scrutiny"; }; }
					{ Yacht = { icon = "sh-yacht.png"; href = grihaSubdomain "yacht"; }; }
          { Glances = { icon = "glances-light.png"; href = grihaSubdomain "glances"; }; }
        ];
      }
			{
		    "Plain Service URLs" = [
					{ "Jellyfin" = { icon = "jellyfin.svg"; href = grihaHost "8096"; }; }
					{ Nextcloud = { icon = "nextcloud.svg"; href = grihaHost "8082"; }; }
					{ Pinchflat = { icon = "pinchflat.png"; href = grihaHost "8945"; }; }
					{ Immich = { icon = "immich.svg"; href = grihaHost "2283"; }; }
					{ Komga = { icon = "komga.svg"; href = grihaHost "7900"; }; }
					{ SilverBullet = { icon = "silverbullet.png"; href = grihaHost "3050"; }; }
					{ Vaultwarden = { icon = "vaultwarden-light.svg"; href = grihaHost "8010"; }; }
					{ "Home Assistant" = { icon = "home-assistant.svg"; href = grihaHost "8123"; }; }
					{ "Warracker" = { icon = "warracker.png"; href = grihaHost "8005"; }; }
					{ "Karakeep" = { icon = "karakeep.png"; href = grihaHost "3000"; }; }
					{ "Paperless-ngx" = { icon = "paperless-ngx.svg"; href = grihaHost "28981"; }; }
					{ "Zipline" = { icon = "zipline-light.svg"; href = grihaHost "8050"; }; }
					{ PdfDing = { icon = "pdfding-light.svg"; href = grihaHost "8000"; }; }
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
