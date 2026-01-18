{ config, ... }: {
	
	services.caddy = {
		enable = true;
		virtualHosts = {
			"test.griha-yantra.com".extraConfig = ''
				reverse_proxy http://127.0.0.1:4000
			'';
		};
	};

	services.uptime-kuma = {
		enable = true;
		settings = {
			HOST = "127.0.0.1";
			PORT = "4000";
		};
	};
}