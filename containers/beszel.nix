{
  config,
  pkgs,
  ...
}: let
  user = "beszel";
  configDir = "/var/lib/beszel";
in {
  users.groups.${user} = {};
  users.users.${user} = {
    group = user;
    home = configDir;
    isSystemUser = true;
  };

  system.activationScripts.setBeszelDir = ''
    mkdir -p ${configDir}
    chown -R ${user}:${user} ${configDir}
  '';
	
	virtualisation.oci-containers.containers.beszel = {
		image = "docker.io/henrygd/beszel";
		autoStart = true;
		# user = "994:992";
		environment = {
			TZ = "America/New_York";
		};
		volumes = [
			"${configDir}:/beszel_data"
		];
		ports = [
			"100.112.12.55:9210:8090"
		];
		#extraOptions = [
			#"--umask=007"
		#];
	};
}