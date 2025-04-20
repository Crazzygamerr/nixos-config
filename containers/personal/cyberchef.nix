{ specialArgs, ... }: {
	virtualisation.oci-containers.containers.cyberchef = {
		image = "ghcr.io/gchq/cyberchef:latest";
		autoStart = true;
		ports = [
			"${specialArgs.myTailscaleIp}:8100:80"
		];
	};
}
