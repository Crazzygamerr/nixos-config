{
  config,
  pkgs,
  ...
}: {
	virtualisation.oci-containers.containers.cyberchef = {
		image = "ghcr.io/gchq/cyberchef:latest";
		autoStart = true;
		ports = [
			"127.0.0.1:8100:80"
		];
	};
}
