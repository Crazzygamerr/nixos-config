{ config, pkgs, ... }: let
  mediaDir = "/srv/media";
  baseUrl = "ranga-yantra.duckdns.org";
	subdomainUrl = subdomain: "${subdomain}.${baseUrl}";
	tailscaleIP = "100.85.67.109";
in { 
  imports = [ 
		../common
		./jellyfin.nix
		# ./monitoring
		# ./nginx.nix
  ];

	users.groups.media.members = [ "jellyfin" "pinchflat" ];
	
  services = {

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