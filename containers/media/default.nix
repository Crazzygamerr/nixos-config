{ ... }:
{
	imports = [
		# ./pdfding.nix
		./pinchflat.nix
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
