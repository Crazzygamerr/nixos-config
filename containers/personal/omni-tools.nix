{ specialArgs, ... }: {
	virtualisation.oci-containers.containers.omni-tools = {
		image = "docker.io/iib0011/omni-tools:latest";
		autoStart = true;
		ports = [
			"${specialArgs.myTailscaleIp}:8070:80"
		];
	};
}
