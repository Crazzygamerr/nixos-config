{ config, pkgs, ... }: let
	baseUrl = "griha-yantra.duckdns.org";
	subdomainUrl = subdomain: "https://${subdomain}.${baseUrl}";
	glancesUrl = "localhost:61208/";
	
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
						  href = subdomainUrl "jellyfin";
				      widget = {
					      type = "jellyfin";
						    url = subdomainUrl "jellyfin";
						    key = jellyfinKey;
								enableBlocks = true;
								enableNowPlaying = false;
					    };
						};
					}
				  {
					  Nextcloud = {
						  icon = "nextcloud.svg";
							href = subdomainUrl "nextcloud";
						  widget = {
							  type = "nextcloud";
								url = subdomainUrl "nextcloud";
								key = "840AC990D0418D260ABEE3F18C54EA6F";
							};
						};
				  }
					{
					  Pinchflat = {
				      icon = "pinchflat.png";
							href = subdomainUrl "pinchflat";
						};
					}	
					{
						Immich = {
							icon = "immich.svg";
							href = subdomainUrl "immich";
						};
					}
					{
					  PdfDing = {
				      icon = "pdfding-light.svg";
							href = subdomainUrl "pdfding";
						};
					}	
					{
					  "Stirling PDF" = {
				      icon = "stirling-pdf.svg";
							href = subdomainUrl "stirling-pdf";
						};
					}	
					{
					  SilverBullet = {
						  icon = "silverbullet.png";
							href = subdomainUrl "silverbullet";
						};
					}	
					{
					  CyberChef = {
						  icon = "cyberchef.png";
							href = subdomainUrl "cyberchef";
						};
					}	
					{
					  "IT Tools" = {
						  icon = "it-tools-light.png";
							href = subdomainUrl "it-tools";
						};
					}	
					{
					  Glances = {
						  icon = "glances-light.png";
							href = subdomainUrl "glances";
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
