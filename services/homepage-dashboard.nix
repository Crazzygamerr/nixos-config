{ config, pkgs, ... }: let
	baseUrl = "griha-yantra.duckdns.org";
	subdomainUrl = subdomain: "https://${subdomain}.${baseUrl}";
	hostUrl = port: "http://100.112.12.55:${port}";
	
	secrets = config.home-manager.users.rishi.sops.secrets;
	tskey = builtins.readFile secrets.tailscale-api-key.path;
	jellyfinKey = builtins.readFile secrets.jellyfin-api-key.path;
	in {
	services.homepage-dashboard = {
    enable = true;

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
					columns = 3; 
					Media = { header = true; style = "row"; columns = 1; };
					Tools = { header = true; style = "row"; columns = 1; };
					Admin = { header = true; style = "row"; columns = 1; };
				}; }
				{ "Plain Service URLs" = { header = true; style = "row"; columns = 4; 
						initiallyCollapsed = true; }; }
      ];
    };

    services = [
      {
        Media = [
					{ Nextcloud = { icon = "nextcloud.svg";	href = subdomainUrl "nextcloud"; }; }
          { Immich = { icon = "immich.svg"; href = subdomainUrl "immich"; }; }
					{ SilverBullet = { icon = "silverbullet.png"; href = subdomainUrl "silverbullet"; }; }
					{
			      Jellyfin = {
						  icon = "jellyfin.svg";
						  href = subdomainUrl "jellyfin";
				      widget = {
					      type = "jellyfin";
						    url = hostUrl "8096";
						    key = jellyfinKey;
								enableBlocks = true;
								enableNowPlaying = false;
					    };
						};
					}
					{ Pinchflat = { icon = "pinchflat.png"; href = subdomainUrl "pinchflat"; }; }
        ];
      }
      {
        Tools = [
					{ "Home Assistant" = { icon = "home-assistant.svg"; href = subdomainUrl "home-assistant"; }; }
					{ PdfDing = { icon = "pdfding-light.svg"; href = subdomainUrl "pdfding"; }; }
					{ "Pingvin Share" = { icon = "pingvin-share.svg"; href = subdomainUrl "pingvin"; }; }
					{ FreshRSS = { icon = "freshrss.svg"; href = subdomainUrl "freshrss"; }; }
					{ "Open WebUI" = { icon = "open-webui-light.svg"; href = subdomainUrl "open-webui"; }; }
					{ "Stirling PDF" = { icon = "stirling-pdf.svg"; href = subdomainUrl "stirling-pdf"; }; }
          { CyberChef = { icon = "cyberchef.png"; href = subdomainUrl "cyberchef"; }; }
          { "IT Tools" = { icon = "it-tools-light.png"; href = subdomainUrl "it-tools"; }; }
          { ConvertX = { icon = "sh-convertx.png"; href = subdomainUrl "convertx"; }; }
        ];
      }
      {
        Admin = [
          { Grafana = { icon = "grafana.svg"; href = subdomainUrl "grafana"; }; }
          { Prometheus = { icon = "prometheus.svg"; href = subdomainUrl "prometheus"; }; }
					{ Scrutiny = { icon = "scrutiny-light.png"; href = subdomainUrl "scrutiny"; }; }
					{ Yacht = { icon = "sh-yacht.png"; href = subdomainUrl "yacht"; }; }
          { Glances = { icon = "glances-light.png"; href = subdomainUrl "glances"; }; }
        ];
      }
			{
		    "Plain Service URLs" = [
					{ "Jellyfin" = { icon = "jellyfin.svg"; href = hostUrl "8096"; }; }
					{ Nextcloud = { icon = "nextcloud.svg"; href = hostUrl "8082"; }; }
					{ Pinchflat = { icon = "pinchflat.png"; href = hostUrl "8945"; }; }
					{ Immich = { icon = "immich.svg"; href = hostUrl "2283"; }; }
					{ "Home Assistant" = { icon = "home-assistant.svg"; href = hostUrl "8123"; }; }
					{ "Pingvin Share" = { icon = "pingvin-share.svg"; href = hostUrl "3030"; }; }
					{ PdfDing = { icon = "pdfding-light.svg"; href = hostUrl "8000"; }; }
					{ FreshRSS = { icon = "freshrss.svg"; href = hostUrl "8150"; }; }
					{ "Open WebUI" = { icon = "open-webui-light.svg"; href = subdomainUrl "8090"; }; }
					{ "Stirling PDF" = { icon = "stirling-pdf.svg"; href = hostUrl "8080"; }; }
					{ SilverBullet = { icon = "silverbullet.png"; href = hostUrl "3000"; }; }
					{ CyberChef = { icon = "cyberchef.png"; href = hostUrl "8100"; }; }
					{ "IT Tools" = { icon = "it-tools-light.png"; href = hostUrl "8110"; }; }
					{ ConvertX = { icon = "sh-convertx.png"; href = hostUrl "8130"; }; }
					{ Scrutiny = { icon = "scrutiny-light.png"; href = hostUrl "8120"; }; }
					{ Yacht = { icon = "sh-yacht.png"; href = hostUrl "8001"; }; }   
					{ Glances = { icon = "glances-light.png"; href = hostUrl "61208"; }; }
					{ Grafana = { icon = "grafana.svg"; href = hostUrl "7000"; }; }
					{ Prometheus = { icon = "prometheus.svg"; href = hostUrl "7100"; }; }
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
