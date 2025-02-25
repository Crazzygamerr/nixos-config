{ config, lib, pkgs, ... }:
{
  virtualisation = {
    containers.enable = true;
    podman = {
      enable = true;
      dockerCompat = true;
			autoPrune.enable = true;
    };

    oci-containers.backend = "podman";
		oci-containers.containers = {
		  pinchflat = {
			  image = "ghcr.io/kieraneglin/pinchflat:v2025.2.20";
				autoStart = true;
				# user = "pinchflat:media";
			  environment = {
				  TZ = "America/New_York";
				};
				volumes = [
				  "/var/lib/pinchflat:/config"
					"/media:/downloads"
				];
				ports = [
				  "8945:8945"
				];
				#extraOptions = [
				 #"--umask=007"
				#];
			};
		};
	};
}
