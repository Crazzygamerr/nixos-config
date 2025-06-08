{ config, pkgs, ... }: let
  mediaDir = "/srv/media";
  baseUrl = "ranga-yantra.duckdns.org";
	subdomainUrl = subdomain: "${subdomain}.${baseUrl}";
	tailscaleIP = "100.85.67.109";
in { 
  imports = [ 
		../common
		./acme.nix
		./jellyfin.nix
		# ./monitoring
		./nginx.nix
  ];
	
	programs.firefox.enable = true;

	users = {
		groups.media.members = [ "jellyfin" "pinchflat" "kodi" ];
		extraUsers.kodi.isNormalUser = true;
	};
	
  services = {
		
		komga = {
			enable = true;
			group = "media";
			settings = {
				server.port = 7900;
      };
		};
		
		displayManager.autoLogin.user = "kodi";
		xserver = {
			enable = true;
			desktopManager.kodi = {
				enable = true;
				package = (pkgs.kodi.withPackages (kodiPkgs: with kodiPkgs; [
					inputstream-adaptive inputstreamhelper keymap jellyfin jellycon youtube invidious
				]));
			};
  		displayManager.lightdm.greeter.enable = false;
		};

		scrutiny = {
		  enable = true;
			collector.enable = true;
			settings.web.listen = {
			  port = 8120;
			  host = tailscaleIP;
			};
		};	
   
    glances = {
      enable = true;
      extraArgs = [ "--webserver" ];     
    };

		clamav = {
		  daemon.enable = true;
			updater.enable = true;
		};	
		
	};
  
}
