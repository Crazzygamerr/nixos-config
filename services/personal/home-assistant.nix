{ specialArgs, ... }: {

	services.home-assistant = {
     enable = true;
		extraPackages = python3Packages: with python3Packages; [
       # postgresql support
       gtts 
     ];
		extraComponents = [ "default_config" "met" "esphome" "mobile_app" "analytics" "tplink" ];
		config = {
			 http = {
				 use_x_forwarded_for = true;
				server_host = [ specialArgs.myTailscaleIp ];
				 trusted_proxies = [ specialArgs.myTailscaleIp ];
			};
			 homeassistant = {
				 unit_system = "metric";
				 time_zone = "America/New_York";
				temperature_unit = "C";
				name = "Home";
				latitude = 40.719074;
				longitude = -74.050552;
			};
			mobile_app = {};
			automation = "!include automations.yaml";	

		};	
	};

}
