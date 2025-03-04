{ config, ... }: let
  dataDir = "/var/lib/postgresql/data";
	nextcloudDir = "/var/lib/nextcloud";

  # TODO: Change the way secrets are passed
	# I don't like mounting the entire directory
	secretsDir = "/run/user/1000/secrets";
	secrets = config.home-manager.users.rishi.sops.secrets;
	postgres_db = secrets.postgres_db.path;
	postgres_user = secrets.postgres_user.path;
	postgres_password = secrets.postgres_password.path;
	nextcloud_pass = secrets.nextcloud-admin-pass.path;
in {

  virtualisation.oci-containers.containers = {
    
		nextcloud = {
		  image = "docker.io/library/nextcloud:31";
			autoStart = true;
			# user = "nextcloud:nextcloud";
			environment  = {
			  POSTGRES_DB_FILE=postgres_db;
        POSTGRES_USER_FILE=postgres_user;
        POSTGRES_PASSWORD_FILE=postgres_password;
				NEXTCLOUD_ADMIN_USER="root";
				NEXTCLOUD_ADMIN_PASSWORD=nextcloud_pass;
				NEXTCLOUD_INIT_HTACCESS="true";
      };
			volumes = [
			  "${nextcloudDir}:/var/www/html"
		    "${secretsDir}:${secretsDir}"
			];
			ports = [
			  "100.112.12.55:8080:80"
			];	
			  
		};
    
	  postgres = {
		  image = "docker.io/library/postgres:17";
		  autoStart = true;
		  # user = "994:992";
		  environment = {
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
		  ports = [
			  "100.112.12.55:5433:5432"
		  ];
	  };
	};
}
