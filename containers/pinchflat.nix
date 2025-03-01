{
  config,
  pkgs,
  ...
}: let
  user = "pinchflat";
  configDir = "/var/lib/pinchflat";
in {
  users.groups.${user} = {};
  users.users.${user} = {
    group = user;
    home = configDir;
    isSystemUser = true;
  };

  system.activationScripts.setPinchflatDir = ''
    mkdir -p ${configDir}
    chown -R ${user}:${user} ${configDir}
  '';
	
	virtualisation.oci-containers.containers.pinchflat = {
		image = "ghcr.io/kieraneglin/pinchflat:v2025.2.20";
		autoStart = true;
		# user = "994:992";
		environment = {
			TZ = "America/New_York";
			# "PUID" = config.users.users.${user}.uid;
			# "PGID" = config.users.groups.${user}.gid;
		};
		volumes = [
			"/var/lib/pinchflat:/config"
			"/media:/downloads"
		];
		ports = [
			"8945:8945"
		];
		#extraOptions = [
			#"--umask=007"
		#];
	};
}