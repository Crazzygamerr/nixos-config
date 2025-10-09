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
		
		greetd = {
			enable = true;
			settings = {
			default_session.command = ''
				${pkgs.greetd.tuigreet}/bin/tuigreet \
					--time \
					--asterisks \
					--user-menu \
					--cmd sway
			'';
			};
		};
		
		dbus.enable = true;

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
