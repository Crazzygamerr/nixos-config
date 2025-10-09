{ inputs, config, pkgs, lib, specialArgs, ... }: let
	hostName = config.networking.hostName;
	dataDir = config.services.syncthing.dataDir;
	windowsSyncthingDir = "/windows/Syncthing";
	simpleVersioning = {
		type = "simple";
		params = {
			keep = "10";
		};
	};
in {
	
	# disabledModules = [
  #   "services/networking/syncthing.nix"
  # ];

  # # then we add an import of the same module from nixpkgs-unstable
  # imports = [
  #   "${inputs.nixpkgs-unstable}/nixos/modules/services/networking/syncthing.nix"
  # ];
	
	system.activationScripts.setSoulseekDir = if hostName == "akasha-nidhi" then ''
	  mkdir -p /srv/soulseek
		chown jellyfin:media /srv/soulseek
  '' else "";
	
	services.syncthing = {
		# package = pkgs.unstable.syncthing;
		enable = true;
		extraFlags = [ "--allow-newer-config" ];
		group = if hostName == "vikshepa-shakti" then "syncthing" else "media";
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
					id = "SRVY6OJ-EBKFQQP-YP53KYH-3QUFICN-JEMKB5T-NISLDGC-OCOWV3B-5P73PAE";
				};
				"akasha-nidhi" = {
					name = "akasha-nidhi";
					id = "NF47XLP-UWGI2CI-W5VATY2-KEGZV3Z-DQ3HK26-FU3OW2M-UJXWFK6-HMTVEAB";
				};
			};
			folders = {
				"le49p-p4cnl" = {
					label = "Logseq";
					devices = [ "windows" "phone" "akasha-nidhi" "vikshepa-shakti" ];
					path = if hostName == "vikshepa-shakti" then "${windowsSyncthingDir}/Logseq" else "${dataDir}/Logseq";
					versioning = {
						type = "staggered";
						params = {
							cleanInterval = "3600"; # 1 hour in seconds
							maxAge = "15552000"; # 180 days in seconds
						};
					};
				};
				"x832o-p5mqr" = {
					label = "Tachiyomi";
					devices = [ "windows" "phone" "akasha-nidhi" "vikshepa-shakti" ];
					path = if hostName == "vikshepa-shakti" then "${windowsSyncthingDir}/Tachiyomi" else "${dataDir}/Tachiyomi";
					versioning = simpleVersioning;
				};
				"9n75z-0ce2g" = {
					label = "WhatsApp";
					devices = [ "windows" "phone" "akasha-nidhi" "vikshepa-shakti" ];
					path = if hostName == "vikshepa-shakti" then "${windowsSyncthingDir}/WhatsApp" else "${dataDir}/WhatsApp";
					versioning = simpleVersioning;
				};
				"y9kqc-ibiad" = if !lib.elem hostName [ "akasha-nidhi" "vikshepa-shakti" ]
				then {} 
				else {
					label = "Soulseek";
					devices = [ "vikshepa-shakti" "akasha-nidhi" "windows" ];
					path = if hostName == "vikshepa-shakti" then "${windowsSyncthingDir}/Soulseek" else "/srv/soulseek";
					versioning = simpleVersioning;
				};
			};
		};
	};
}
