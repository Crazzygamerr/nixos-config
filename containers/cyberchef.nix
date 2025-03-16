{
  config,
  pkgs,
  ...
}: {
	virtualisation.oci-containers.containers.cyberchef = {
		image = "ghcr.io/gchq/cyberchef:latest";
		autoStart = true;
		ports = [
			"100.112.12.55:8100:80"
		];
	};
}
