{ specialArgs, ... }: {
	virtualisation.oci-containers.containers.it-tools = {
		image = "ghcr.io/corentinth/it-tools:latest";
		autoStart = true;
		ports = [
			"${specialArgs.myTailscaleIp}:8110:80"
		];
	};
}
