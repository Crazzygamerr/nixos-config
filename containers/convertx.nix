{ ... }: let
  configDir = "/var/lib/convertx";
in {

	system.activationScripts.setConvertXDir = ''
	  mkdir -p ${configDir}
  '';

  virtualisation.oci-containers.containers.convertx = {
    image = "ghcr.io/c4illin/convertx";
    autoStart = true;
    ports = [ 
		  "100.112.12.55:8130:3000"
    ];
    volumes = [
		  "${configDir}:/app/data"
    ];
  };
}
