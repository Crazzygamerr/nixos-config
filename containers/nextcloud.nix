{ config, ... }: let
  dataDir = "/var/lib/postgresql/data";

  # TODO: Change the way secrets are passed
	# I don't like mounting the entire directory
	secretsDir = "/run/user/1000/secrets";
	secrets = config.home-manager.users.rishi.sops.secrets;
	postgres_db = secrets.postgres_db.path;
	postgres_user = secrets.postgres_user.path;
	postgres_password = secrets.postgres_password.path;
in {

  virtualisation.oci-containers.containers.postgres = {
		image = "docker.io/library/postgres:17";
		autoStart = true;
		# user = "994:992";
		environment = {
			TZ = "America/New_York";
			POSTGRES_DB_FILE=postgres_db;
      POSTGRES_USER_FILE=postgres_user;
      POSTGRES_PASSWORD_FILE=postgres_password;
			# "PUID" = config.users.users.${user}.uid;
			# "PGID" = config.users.groups.${user}.gid;
		};
		volumes = [
		  "${dataDir}:${dataDir}"
		  "${secretsDir}:${secretsDir}"
		];
		#ports = [
			#"8945:8945"
		#];
	};
}
