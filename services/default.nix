{ config, pkgs, ... }:
{ 
  disabledModules = [ "services/web-apps/dashy.nix" ];
  imports = [ 
	  /home/rishi/nixos-config/containers/dashy.nix
  ];

  services.immich = {
	  enable = true;
		host = "akasha-nidhi.rove-adhara.ts.net";
  };

  # TODO: Remove secret
  environment.etc."nextcloud-admin-pass".text = "This7-Must5-Be1-Changed9";
  services.nextcloud = {
    enable = true;
    package = pkgs.nextcloud30;
    hostName = "akasha-nidhi";

    #services.nextcloud.home = "/nextcloud";
		#nginx.enable = true;
		#https = true;

    maxUploadSize = "5G";
		database.createLocally = true;
    config.adminpassFile = "/etc/nextcloud-admin-pass";
    config.dbtype = "sqlite";
		configureRedis = true;

		extraApps = {
      inherit (config.services.nextcloud.package.packages.apps) contacts calendar news onlyoffice;
    };
    extraAppsEnable = true;

		settings.enabledPreviewProviders = [
      "OC\\Preview\\BMP"
      "OC\\Preview\\GIF"
      "OC\\Preview\\JPEG"
      "OC\\Preview\\Krita"
      "OC\\Preview\\MarkDown"
      "OC\\Preview\\MP3"
      "OC\\Preview\\OpenDocument"
      "OC\\Preview\\PNG"
      "OC\\Preview\\TXT"
      "OC\\Preview\\XBitmap"
      "OC\\Preview\\HEIC"
    ];
	};

  services.jellyfin.enable = true;

  # services.komga.enable = true;

  services.glances = {
    enable = true;
    extraArgs = [
      "--webserver"
      # "--disable-webui"
    ];     
  };

	services.dashy = {
    enable = true;
		imageTag = "release-3.1.1";
    extraOptions = [
      "-p"
			"8081:80"
    ];
    settings = {
	    appConfig = {
		    cssThemes = [
			    "example-theme-1"
			    "example-theme-2"
		    ];
		    enableFontAwesome = true;
		    fontAwesomeKey = "e9076c7025";
		    theme = "thebe";
	    };
	    pageInfo = {
		    description = "My Awesome Dashboard";
		    navLinks = [
			    {
				    path = "/";
				    title = "Home";
			    }
			    {
				    path = "https://example.com";
				    title = "Example 1";
			    }
			    {
				    path = "https://example.com";
				    title = "Example 2";
			    }
		    ];
		    title = "Dashy";
	    };
	    sections = [
		    {
			    displayData = {
				    collapsed = true;
				    cols = 2;
				    customStyles = "border: 2px dashed red;";
				    itemSize = "large";
			    };
			    items = [
				    {
					    backgroundColor = "#0079ff";
					    color = "#00ffc9";
					    description = "Source code and documentation on GitHub";
					    icon = "fab fa-github";
					    target = "sametab";
					    title = "Source";
					    url = "https://github.com/Lissy93/dashy";
				    }
				    {
					    description = "View currently open issues, or raise a new one";
					    icon = "fas fa-bug";
					    title = "Issues";
					    url = "https://github.com/Lissy93/dashy/issues";
				    }
				    {
					    description = "Live Demo #1";
					    icon = "fas fa-rocket";
					    target = "iframe";
					    title = "Demo 1";
					    url = "https://dashy-demo-1.as93.net";
				    }
				    {
					    description = "Live Demo #2";
					    icon = "favicon";
					    target = "newtab";
					    title = "Demo 2";
					    url = "https://dashy-demo-2.as93.net";
				    }
			    ];
			    name = "Getting Started";
		    }
	    ];
    };
	};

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
				arcane-nebula = {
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
						  href = "http://arcane-nebula:8096";
				      widget = {
					      type = "jellyfin";
						    url = "https://arcane-nebula:8920";
						    key = "389cb340db0f441e9cea0c7a4e453885";
								enableBlocks = true;
								enableNowPlaying = false;
					    };
						};
					}
				  {
					  Nextcloud = {
						  icon = "nextcloud.svg";
							href = "http://arcane-nebula:80";
						  widget = {
							  type = "nextcloud";
								url = "http://arcane-nebula:80";
								key = "840AC990D0418D260ABEE3F18C54EA6F";
							};
						};
				  }
			  ];
			}

			{
		    Network = [
				  {
			      "arcane-nebula" = {
						  icon = "tailscale.svg";
						  href = "https://login.tailscale.com/admin/machines/100.85.67.109";
				      widget = {
					      type = "tailscale";
							  deviceid = "nGcxVFSPHZ11CNTRL";
								key = "tskey-api-kJffm9V7ma11CNTRL-qVNFLfyYJMGFDyQ7TiHAPGwLj3tBA64z";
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
								key = "tskey-api-kJffm9V7ma11CNTRL-qVNFLfyYJMGFDyQ7TiHAPGwLj3tBA64z";
					    };
						};
				  }
			  ];
			}

      {
        arcane-nebula = let
          glancesUrl = "http://arcane-nebula:61208";
        in [
#	  {
# 	    System = {
# 	      icon = "mdi-server";
# 	      ping = "https://100.85.67.109";
# 	      statusStyle = "dot";
#               widget = {
#                 type = "glances";
#                 url = glancesUrl;
#                 metric = "info";
# 		version = "4";
#               };
# 	    };
# 	  }
          {
            "CPU" = {
						  href = "http://arcane-nebula:61208/";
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
						  href = "http://arcane-nebula:61208/";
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
						  href = "http://arcane-nebula:61208/";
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
						  href = "http://arcane-nebula:61208/";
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
						  href = "http://arcane-nebula:61208/";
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
						  href = "http://arcane-nebula:61208/";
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
