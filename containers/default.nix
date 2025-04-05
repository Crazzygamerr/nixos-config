{ config, lib, pkgs, ... }:
{
	imports = [
	  ./convertx.nix
	  ./cyberchef.nix
		./dockerproxy.nix
		./freshrss.nix
		./it-tools.nix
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
