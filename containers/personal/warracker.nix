{ config, pkgs, specialArgs, ... }: let
	warranty-password = builtins.readFile config.sops.secrets.warranty-password.path;
	warranty-secret-key = builtins.readFile config.sops.secrets.warranty-secret-key.path;
in {	
	
	system.activationScripts.ensure-warracker-network = ''
		${pkgs.podman}/bin/podman network exists warracker || ${pkgs.podman}/bin/podman network create -d bridge warracker
	'';
	
	virtualisation.oci-containers.containers = {
		warracker = {
			image = "ghcr.io/sassanix/warracker/main:latest";
			autoStart = true;
			environment = {
				TZ = "America/New_York";
			#   - SMTP_HOST=smtp.email.com
			#   - SMTP_PORT=465
			#   - SMTP_USERNAME=youremail@email.com
			#   - SMTP_PASSWORD=password
				DB_HOST = "warrackerdb";
				DB_NAME = "warranty_db";
				DB_USER = "warranty_user"; 
				DB_PASSWORD = warranty-password;
				SECRET_KEY = warranty-secret-key;
				MAX_UPLOAD_MB = "32"; # Set max upload size to 32MB
				NGINX_MAX_BODY_SIZE_VALUE = "32M"; # For Nginx, ensure this matches MAX_UPLOAD_MB in concept (e.g., 32M)
				WARRACKER_MEMORY_MODE = "optimized"; # Options: optimized (default), ultra-light
				PYTHONUNBUFFERED = "1";
			};
			volumes = [ "/var/lib/warracker:/data/uploads" ];
			networks = [ "warracker" ];
			ports = [ "${specialArgs.myTailscaleIp}:8005:80" ];
		};
		
    warrackerdb = {
      image = "postgres:15-alpine";
			autoStart = true;
      environment = {
        POSTGRES_DB = "warranty_db";
        POSTGRES_USER = "warranty_user";
        POSTGRES_PASSWORD = warranty-password;
      };
      volumes = [ "/var/lib/warrackerdb:/var/lib/postgresql/data" ];
			networks = [ "warracker" ];
    };
	};
}