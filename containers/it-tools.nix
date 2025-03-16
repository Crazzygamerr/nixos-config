{
  config,
  pkgs,
  ...
}: {
	virtualisation.oci-containers.containers.it-tools = {
		image = "ghcr.io/corentinth/it-tools:latest";
		autoStart = true;
		ports = [
			"127.0.0.1:8110:80"
		];
	};
}
