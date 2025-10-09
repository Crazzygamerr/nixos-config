{ ... }: {
  services = {
    postgresql = {
      enable = true;
      ensureDatabases = [ "nextcloud" ];
      ensureUsers = [{
        name = "nextcloud";
				ensureDBOwnership = true;
      }];
    };

    postgresqlBackup = {
      enable = true;
      location = "/data/backup/nextclouddb";
		  backupAll = true;
    };
  };

  # ensure postgresql db is started with nextcloud
  systemd = {
    services."nextcloud-setup" = {
      requires = [ "postgresql.service" ];
      after = [ "postgresql.service" ];
    };
  };
}
