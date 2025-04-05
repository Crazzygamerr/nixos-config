{ config, pkgs, ... }: let
	baseUrl = "griha-yantra.duckdns.org";
	subdomainUrl = subdomain: {
		href = "https://${subdomain}.${baseUrl}";
		ping = "https://${subdomain}.${baseUrl}";
	};
	hostUrl = port: {
		href = "http://100.112.12.55:${port}";
		ping = "http://100.112.12.55:${port}";
	};
	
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
					{ Nextcloud = { icon = "nextcloud.svg";	}; // subdomainUrl "nextcloud" }
          { Immich = { icon = "immich.svg"; }; // subdomainUrl "immich" }
					{ SilverBullet = { icon = "silverbullet.png"; }; // subdomainUrl "silverbullet" }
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
					{ Pinchflat = { icon = "pinchflat.png"; }; // subdomainUrl "pinchflat" }
        ];
      }
      {
        Tools = [
					{ PdfDing = { icon = "pdfding-light.svg"; }; // subdomainUrl "pdfding" }
					{ FreshRSS = { icon = "freshrss.svg"; }; // subdomainUrl "freshrss" }
					{ "Open WebUI" = { icon = "open-webui-light.svg"; }; // subdomainUrl "open-webui" }
					{ "Stirling PDF" = { icon = "stirling-pdf.svg"; }; // subdomainUrl "stirling-pdf" }
          { CyberChef = { icon = "cyberchef.png"; }; // subdomainUrl "cyberchef" }
          { "IT Tools" = { icon = "it-tools-light.png"; }; // subdomainUrl "it-tools" }
          { ConvertX = { icon = "sh-convertx.png"; }; // subdomainUrl "convertx" }
        ];
      }
      {
        Admin = [
          { Grafana = { icon = "grafana.svg"; }; // subdomainUrl "grafana" }
          { Prometheus = { icon = "prometheus.svg"; }; // subdomainUrl "prometheus" }
					{ Scrutiny = { icon = "scrutiny-light.png"; }; // subdomainUrl "scrutiny" }
					{ Yacht = { icon = "sh-yacht.png"; }; // subdomainUrl "yacht" }
          { Glances = { icon = "glances-light.png"; }; // subdomainUrl "glances" }
        ];
      }
			{
		    "Plain Service URLs" = [
					{ "Jellyfin" = { icon = "jellyfin.svg"; }; // hostUrl "8096" }
					{ Nextcloud = { icon = "nextcloud.svg"; }; // hostUrl "8082" }
					{ Pinchflat = { icon = "pinchflat.png"; }; // hostUrl "8945" }
					{ Immich = { icon = "immich.svg"; }; // hostUrl "2283" }
					{ PdfDing = { icon = "pdfding-light.svg"; }; // hostUrl "8000" }
					{ FreshRSS = { icon = "freshrss.svg"; }; // hostUrl "8150" }
					{ "Open WebUI" = { icon = "open-webui-light.svg"; }; // subdomainUrl "8090" }
					{ "Stirling PDF" = { icon = "stirling-pdf.svg"; }; // hostUrl "8080" }
					{ SilverBullet = { icon = "silverbullet.png"; }; // hostUrl "3000" }
					{ CyberChef = { icon = "cyberchef.png"; }; // hostUrl "8100" }
					{ "IT Tools" = { icon = "it-tools-light.png"; }; // hostUrl "8110" }
					{ ConvertX = { icon = "sh-convertx.png"; }; // hostUrl "8130" }
					{ Scrutiny = { icon = "scrutiny-light.png"; }; // hostUrl "8120" }
					{ Yacht = { icon = "sh-yacht.png"; }; // hostUrl "8001" }   
					{ Glances = { icon = "glances-light.png"; }; // hostUrl "61208" }
					{ Grafana = { icon = "grafana.svg"; }; // hostUrl "7000" }
					{ Prometheus = { icon = "prometheus.svg"; }; // hostUrl "7100" }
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
