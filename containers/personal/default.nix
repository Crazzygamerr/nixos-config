{ config, lib, pkgs, specialArgs, ... }:
{
	imports = [
	  ./convertx.nix
		./pinchflat.nix
		./open-regex.nix
		./silverbullet.nix
		./warracker.nix
		../common/yacht.nix
	];

	users.groups.podman = {};	
  virtualisation = {
    containers.enable = true;
    podman = {
      enable = true;
      dockerCompat = true;
			autoPrune.enable = true;
    };

		oci-containers = {
			backend = "podman";
			containers = {
				
				cyberchef = {
					image = "ghcr.io/gchq/cyberchef:latest";
					autoStart = true;
					ports = [ "${specialArgs.myTailscaleIp}:8100:80" ];
				};
				
				excalidraw = {
					image = "docker.io/excalidraw/excalidraw:latest";
					autoStart = true;
					ports = [ "${specialArgs.myTailscaleIp}:5000:80" ];
				};
				
				it-tools = {
					image = "ghcr.io/corentinth/it-tools:latest";
					autoStart = true;
					ports = [ "${specialArgs.myTailscaleIp}:8110:80" ];
				};
				
			};
		};
	};
}
