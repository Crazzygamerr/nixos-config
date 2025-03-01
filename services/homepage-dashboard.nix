{ config, pkgs, ... }: let
	baseUrl = "http://akasha-nidhi.rove-adhara.ts.net"
	glancesUrl = "${baseUrl}:61208/"
	
	tskey = "tskey-api-kJffm9V7ma11CNTRL-qVNFLfyYJMGFDyQ7TiHAPGwLj3tBA64z"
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
				{
				akasha-nidhi = {
				  header = true;
	        style = "row";
	        columns = 3;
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
						    url = "${baseUrl}:8920";
						    key = "389cb340db0f441e9cea0c7a4e453885";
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
						Immich = {
							icon = "immich.svg";
							href = "${baseUrl}:2283";
							widget = {
								type = "immich";
								url = "${baseUrl}:2283";
								key = "immich-key";
								version = 2;
							};
						}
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

      {
        akasha-nidhi = [
          {
            "CPU" = {
						  href = glancesUrl;
              widget = {
                type = "glances";
                url = glancesUrl;
                metric = "cpu";
		version = "4";
              };
            };
          }
          {
            "RAM" = {
						  href = glancesUrl;
              widget = {
                type = "glances";
                url = glancesUrl;
                metric = "memory";
		version = "4";
              };
            };
          }
          {
            "Processes" = {
						  href = glancesUrl;
              widget = {
                type = "glances";
                url = glancesUrl;
                metric = "process";
		version = "4";
              };
            };
          }
	  {
            "Network" = {
						  href = glancesUrl;
              widget = {
                type = "glances";
                url = glancesUrl;
                metric = "network:enp5s0";
	        version = "4";
              };
            };
          }
          {
            "Hard Disk" = {
						  href = glancesUrl;
              widget = {
                type = "glances";
                url = glancesUrl;
                metric = "fs:/";
 	        version = "4";
              };
            };
          }
          {
            "CPU Temp" = {
						  href = glancesUrl;
              widget = {
                type = "glances";
                url = glancesUrl;
                metric = "sensor:CPU";
 	        version = "4";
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
			  ];
			}
		];
  };
}