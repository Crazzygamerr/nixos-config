{ specialArgs, ... }: {
  virtualisation.oci-containers.containers.yacht = {
		image = "docker.io/selfhostedpro/yacht:latest";
		autoStart = true;
		volumes = [
			"/var/run/podman/podman.sock:/var/run/docker.sock"
		  "yacht:/config"
		];
		ports = [
			"${specialArgs.myTailscaleIp}:8001:8000"
		];
	};
}
