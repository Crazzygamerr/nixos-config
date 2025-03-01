{ config, lib, pkgs, ... }:
{
	imports = [
		./dashy.nix
		./pinchflat.nix
		./silverbullet.nix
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
