{ config, lib, pkgs, ... }:
{
	imports = [
	  ./convertx.nix
	  ./cyberchef.nix
		./excalidraw.nix
		./it-tools.nix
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

    oci-containers.backend = "podman";
	};
}
