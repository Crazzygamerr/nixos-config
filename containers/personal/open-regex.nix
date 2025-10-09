{ specialArgs, ... }: {
	virtualisation.oci-containers.containers.open-regex = {
		image = "docker.io/sunnev/openregex:latest";
		autoStart = true;
		environment = {
			OPENREGEX_LOG_LEVEL = "ERROR";
			OPENREGEX_TIMEOUT_S = "5";
			GUNICORN_WORKERS = "1";
			GUNICORN_THREADS = "4";
		};
		ports = [
			"${specialArgs.myTailscaleIp}:8060:5000"
		];
	};
}
