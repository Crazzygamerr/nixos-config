{
  virtualisation.oci-containers.containers.yacht = {
		image = "docker.io/selfhostedpro/yacht:latest";
		autoStart = true;
		volumes = [
			"/var/run/podman/podman.sock:/var/run/docker.sock"
		  "yacht:/config"
		];
		ports = [
			"100.112.12.55:8001:8000"
		];
	};
}
