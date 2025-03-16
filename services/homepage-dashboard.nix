{ config, pkgs, ... }: let
	baseUrl = "http://akasha-nidhi.rove-adhara.ts.net";
	glancesUrl = "${baseUrl}:61208/";
	
	secrets = config.home-manager.users.rishi.sops.secrets;
	tskey = builtins.readFile secrets.tailscale-api-key.path;
	jellyfinKey = builtins.readFile secrets.jellyfin-api-key.path;
	in {
	services.homepage-dashboard = {
    enable = true;

		widgets = [
      {
        greeting = {
          text_size = "md";
	        text = "Welcome back, Rishi";
        };
      }
      {
        search = {
          provider = "duckduckgo";
          target = "_blank";
        };
      }
      {
        openmeteo = {
	        latitude = "40";
	        longitude = "-74";
	        units = "metric";
	        cache = 1;
	      };               
      }
      {
        datetime = {
	        text_size = "md";
	        format = {
	          timeStyle = "short";
	          dateStyle = "short";
	        };
	      };
      }
    ];

    settings = {
      headerStyle = "clean";
      layout = [
			  {
          Services = {
				    header = true;
	          style = "row";
	          columns = 2;
	        };
				}
				{
          Network = {
				    header = true;
	          style = "row";
	          columns = 2;
	        };
        }
      ];
    };

    services = [
			{
		    Services = [
				  {
			      Jellyfin = {
						  icon = "jellyfin.svg";
						  href = "${baseUrl}:8096";
				      widget = {
					      type = "jellyfin";
						    url = "${baseUrl}:8096";
						    key = jellyfinKey;
								enableBlocks = true;
								enableNowPlaying = false;
					    };
						};
					}
				  {
					  Nextcloud = {
						  icon = "nextcloud.svg";
							href = "${baseUrl}:80";
						  widget = {
							  type = "nextcloud";
								url = "${baseUrl}:80";
								key = "840AC990D0418D260ABEE3F18C54EA6F";
							};
						};
				  }
					{
					  Pinchflat = {
				      icon = "pinchflat.png";
							href = "${baseUrl}:8945";
						};
					}	
					{
						Immich = {
							icon = "immich.svg";
							href = "${baseUrl}:2283";
						};
					}
					{
					  PdfDing = {
				      icon = "pdfding-light.svg";
							href = "${baseUrl}:8000";
						};
					}	
					{
					  "Stirling PDF" = {
				      icon = "stirling-pdf.svg";
							href = "${baseUrl}:8080";
						};
					}	
					{
					  SilverBullet = {
						  icon = "silverbullet.png";
							href = "${baseUrl}:3000";
						};
					}	
					{
					  CyberChef = {
						  icon = "cyberchef.png";
							href = "${baseUrl}:8100";
						};
					}	
					{
					  "IT Tools" = {
						  icon = "it-tools-light.png";
							href = "${baseUrl}:8110";
						};
					}	
			  ];
			}

			{
		    Network = [
				  {
			      "akasha-nidhi" = {
						  icon = "tailscale.svg";
						  href = "https://login.tailscale.com/admin/machines/100.112.12.55";
				      widget = {
					      type = "tailscale";
							  deviceid = "nTu232rds221CNTRL";
								key = tskey;
					    };
						};
				  }
				  {
			      "Laptop-k04tso0f" = {
						  icon = "tailscale.svg";
						  href = "https://login.tailscale.com/admin/machines/100.101.115.11";
				      widget = {
					      type = "tailscale";
							  deviceid = "njBsgaBMqk11CNTRL";
								key = tskey;
					    };
						};
				  }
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
