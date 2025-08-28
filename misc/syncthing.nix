{ config, lib, specialArgs, ... }: let
	hostName = config.networking.hostName;
  homeDir = config.home-manager.users.rishi.home.homeDirectory;
in {
	
	system.activationScripts.setSoulseekDir = if hostName == "akasha-nidhi" then ''
	  mkdir -p /srv/soulseek
		chown jellyfin:media /srv/soulseek
  '' else "";
	
	services.syncthing = {
		enable = true;
		group = "media";
		openDefaultPorts = true;
		guiAddress = "${specialArgs.myTailscaleIp}:8384";
		overrideDevices = true;
		overrideFolders = true;
		settings = {
			devices = {
				"phone" = {
					name = "phone";
					id = "K5QN3HB-YISDY32-LWQV433-TYUANHW-ASXLX3S-WTLHBT4-7LUYQ3M-73SPIQF";
				};
				"windows" = {
					name = "windows";
					id = "NU5NK7F-GH4CCGN-UQT22RP-7MDQ7ET-OVKT3QB-P7JUUWX-DPQI4FR-4BEDEQL";
				};
				"vikshepa-shakti" = {
					name = "vikshepa-shakti";
					id = "<INSERT_ID_HERE>";
				};
				"akasha-nidhi" = {
					name = "akasha-nidhi";
					id = "NF47XLP-UWGI2CI-W5VATY2-KEGZV3Z-DQ3HK26-FU3OW2M-UJXWFK6-HMTVEAB";
				};
			};
			folders = {
				"Logseq" = {
					path = "${homeDir}/Logseq";
					devices = [ "windows" "phone" "akasha-nidhi" ];
					versioning = {
						type = "staggered";
						params = {
							cleanInterval = "3600"; # 1 hour in seconds
							maxAge = "15552000"; # 180 days in seconds
						};
					};
				};
				"Tachiyomi" = {
					path = "${homeDir}/Tachiyomi";
					devices = [ "windows" "phone" "akasha-nidhi" ];
					versioning = {
						type = "simple";
						params = {
							keep = "10";
						}; 
					};
				};
				"WhatsApp" = {
					path = "${homeDir}/WhatsApp";
					devices = [ "windows" "phone" "akasha-nidhi" ];
					versioning = {
						type = "simple";
						params = {
							keep = "10";
						}; 
					};
				};
				"Soulseek" = if !lib.elem hostName [ "akasha-nidhi" "vikshepa-shakti" ]
				then {} 
				else {
					path = if hostName == "vikshepa-shakti" then "${homeDir}/Nicotine" else "/srv/soulseek";
					devices = [ "vikshepa-shakti" "akasha-nidhi" ];
					versioning = {
						type = "simple";
						params = {
							keep = "10";
						};
					};
				};
			};
		};
	};
}