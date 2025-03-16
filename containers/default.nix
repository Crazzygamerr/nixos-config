{ config, lib, pkgs, ... }:
{
	imports = [
	  ./cyberchef.nix
		./dashy.nix
		./it-tools.nix
		./pdfding.nix
		./pinchflat.nix
		./silverbullet.nix
		./nextcloud.nix
	];

	users.groups.podman = {};	
  virtualisation = {
    containers.enable = true;
    podman = {
      enable = true;
      dockerCompat = true;
			autoPrune.enable = true;
    };

    oci-containers.backend = "podman";
	};
}
