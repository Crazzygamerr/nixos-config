{
  config,
  pkgs,
  ...
}: {
	virtualisation.oci-containers.containers.it-tools = {
		image = "ghcr.io/corentinth/it-tools:latest";
		autoStart = true;
		ports = [
			"100.112.12.55:8110:80"
		];
	};
}
