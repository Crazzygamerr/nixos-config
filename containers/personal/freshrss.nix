{ specialArgs, ... }: let
  user = "freshrss";
  configDir = "/var/lib/freshrss";
in {
  users.groups.${user} = {};
  users.users.${user} = {
    group = user;
    home = configDir;
    isSystemUser = true;
  };

  system.activationScripts.setFreshRSSDir = ''
    mkdir -p ${configDir}
    chown -R ${user}:${user} ${configDir}
  '';
	
	virtualisation.oci-containers.containers.freshrss = {
		image = "docker.io/freshrss/freshrss:latest";
		autoStart = true;
		# user = "994:992";
		environment = {
			TZ = "America/New_York";
			CRON_MIN = "1,31";
		};
		volumes = [
			"${configDir}/data:/var/www/FreshRSS/data"
			"${configDir}/extensions:/var/www/FreshRSS/extensions"
		];
		ports = [
			"${specialArgs.myTailscaleIp}:8150:80"
		];
		#extraOptions = [
			#"--umask=007"
		#];
	};
}
