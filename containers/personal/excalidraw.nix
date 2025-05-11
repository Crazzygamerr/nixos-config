{ specialArgs, ... }: {
  virtualisation.oci-containers.containers.excalidraw = {
		image = "docker.io/excalidraw/excalidraw:latest";
		autoStart = true;
		ports = [
						"${specialArgs.myTailscaleIp}:5000:80"
		];
	};
}