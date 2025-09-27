{ specialArgs, ... }:
{
	services = {
		invidious = {
			enable = true;
			port = 3500;
			address = specialArgs.myTailscaleIp;
			domain = "invidious.ranga-yantra.duckdns.org";
			sig-helper.enable = true;
			http3-ytproxy.enable = true;				
		};
	};		
}