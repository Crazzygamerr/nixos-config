{
  config,
  pkgs,
  ...
}: let
  user = "silverbullet";
  configDir = "/var/lib/silverbullet";
in {
  users.groups.${user} = {};
  users.users.${user} = {
    group = user;
    home = configDir;
    isSystemUser = true;
  };

  system.activationScripts.setSilverbulletDir = ''
    mkdir -p ${configDir}
    chown -R ${user}:${user} ${configDir}
  '';
	
	virtualisation.oci-containers.containers.silverbullet = {
		image = "ghcr.io/silverbulletmd/silverbullet:0.10.4";
		autoStart = true;
		# user = "990:986";
		volumes = [
			"${configDir}:/space"
		];
		ports = [
			"100.112.12.55:3000:3000"
		]; 
	};	
}
