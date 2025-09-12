{ config, ... }: {

  services.restic.backups = {
		personal = {
			initialize = true;
			repository = "/var/backup/personal";
			passwordFile = config.sops.secrets.restic_personal_bkp_pass.path; 
			paths = [
				"/var/lib"
				"/data"
			];
			pruneOpts = [
				"--keep-daily 7"
				"--keep-monthly 12"
			];
			backupPrepareCommand = "/run/current-system/sw/bin/nextcloud-occ maintenance:mode --on";
			backupCleanupCommand = "/run/current-system/sw/bin/nextcloud-occ maintenance:mode --off";
		};
	};

}
