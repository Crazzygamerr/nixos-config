{ config, pkgs, ... }: let
  mediaDir = "/srv/media";
in { 
  disabledModules = [ "services/web-apps/dashy.nix" ];
  imports = [ 
		./homepage-dashboard.nix
		./nextcloud.nix
  ];

	users.groups.media.members = [ "jellyfin" "pinchflat" ];
  system.activationScripts.setSrvDir = ''
    mkdir -p /srv/media 
    chown -R jellyfin:media /srv/media
		setfacl -m g:media:rwx u:jellyfin:rwx u:pinchflat:rwx /srv/media
  '';

	
  services.immich = {
	  enable = true;
		host = "akasha-nidhi.rove-adhara.ts.net";
  };

  users.groups.jellyfin = {};
  users.users.jellyfin = {
    group = "jellyfin";
    home = "/var/lib/jellyfin";
    isSystemUser = true;
  };

  system.activationScripts.setJellyfinDir = ''
    mkdir -p /var/lib/jellyfin 
    chown -R jellyfin:jellyfin /var/lib/jellyfin
  '';
  services.jellyfin.enable = true;

  # services.komga.enable = true;

  services.glances = {
    enable = true;
    extraArgs = [
      "--webserver"
      # "--disable-webui"
    ];     
  };

	# services.dashy = {
  #   enable = true;
	# 	imageTag = "release-3.1.1";
  #   extraOptions = [
  #     "-p"
	# 		"8081:80"
  #   ];
  #   settings = {
	#     appConfig = {
	# 	    cssThemes = [
	# 		    "example-theme-1"
	# 		    "example-theme-2"
	# 	    ];
	# 	    enableFontAwesome = true;
	# 	    fontAwesomeKey = "e9076c7025";
	# 	    theme = "thebe";
	#     };
	#     pageInfo = {
	# 	    description = "My Awesome Dashboard";
	# 	    navLinks = [
	# 		    {
	# 			    path = "/";
	# 			    title = "Home";
	# 		    }
	# 		    {
	# 			    path = "https://example.com";
	# 			    title = "Example 1";
	# 		    }
	# 		    {
	# 			    path = "https://example.com";
	# 			    title = "Example 2";
	# 		    }
	# 	    ];
	# 	    title = "Dashy";
	#     };
	#     sections = [
	# 	    {
	# 		    displayData = {
	# 			    collapsed = true;
	# 			    cols = 2;
	# 			    customStyles = "border: 2px dashed red;";
	# 			    itemSize = "large";
	# 		    };
	# 		    items = [
	# 			    {
	# 				    backgroundColor = "#0079ff";
	# 				    color = "#00ffc9";
	# 				    description = "Source code and documentation on GitHub";
	# 				    icon = "fab fa-github";
	# 				    target = "sametab";
	# 				    title = "Source";
	# 				    url = "https://github.com/Lissy93/dashy";
	# 			    }
	# 			    {
	# 				    description = "View currently open issues, or raise a new one";
	# 				    icon = "fas fa-bug";
	# 				    title = "Issues";
	# 				    url = "https://github.com/Lissy93/dashy/issues";
	# 			    }
	# 			    {
	# 				    description = "Live Demo #1";
	# 				    icon = "fas fa-rocket";
	# 				    target = "iframe";
	# 				    title = "Demo 1";
	# 				    url = "https://dashy-demo-1.as93.net";
	# 			    }
	# 			    {
	# 				    description = "Live Demo #2";
	# 				    icon = "favicon";
	# 				    target = "newtab";
	# 				    title = "Demo 2";
	# 				    url = "https://dashy-demo-2.as93.net";
	# 			    }
	# 		    ];
	# 		    name = "Getting Started";
	# 	    }
	#     ];
  #   };
	# };

  
}
