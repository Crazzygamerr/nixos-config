{ config, lib, pkgs, ... }:
{
	imports = [
		./beszel.nix
	  ./convertx.nix
	  ./cyberchef.nix
		./dashy.nix
		./freshrss.nix
		./it-tools.nix
		./nextcloud.nix
		./pdfding.nix
		./pinchflat.nix
		./silverbullet.nix
		./yacht.nix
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
