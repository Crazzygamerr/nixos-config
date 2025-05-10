{ config, ... }: {

  # Setting the password here in plaintext, as the media backup doesn't have sensitive info
  environment.etc."media-restic-password" = {
    user = "rishi";
	  text = "media";
		mode = "0644";
	};

  services.restic.backups = {
		media = {
			initialize = true;
			repository = "/var/backup/media";
			passwordFile = "/etc/media-restic-password"; 
			paths = [
				"/var/lib/pinchflat"
				"/var/lib/jellyfin"
				"/srv/Music"
			];
			pruneOpts = [
				"--keep-daily 7"
				"--keep-monthly 12"
			];
		};
	};
}
