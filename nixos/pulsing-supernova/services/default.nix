{ config, ... }: let
	baseUrl = "griha-yantra.com";
	subdomainUrl = subdomain: "${subdomain}.${baseUrl}";
in {
	
	networking.firewall.allowedTCPPorts = [ config.services.qbittorrent.torrentingPort ];
	services = {
		
		jackett.enable = true;
		
		qbittorrent = {
			enable = true;
			webuiPort = 8040;
			torrentingPort = 32000;
		};
		
		# slskd = {
		# 	enable = true;
		# 	openFirewall = true;
		# 	domain = subdomainUrl "slskd";
		# 	# nginx
		# 	settings = {
		# 		web.https.disabled = false;
		# 		flags.force_share_scan = true;
		# 	};
		# };
		
	};
	
}