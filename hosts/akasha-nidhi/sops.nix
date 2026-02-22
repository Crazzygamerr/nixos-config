{ config, ... }: {
	sops = {
    age.keyFile = "/home/rishi/.config/sops/age/keys.txt";
    age.sshKeyPaths = [ "/home/rishi/.ssh/id_ed25519" ];
    
    defaultSopsFile = ../../secrets/akasha-nidhi.yaml;
    secrets = {
      nextcloud-admin-pass = {
				owner = "nextcloud";
				group = "nextcloud";
				path = "/etc/nextcloud-admin-pass";
			};
      jellyfin-api-key = {
				owner = "rishi";
				group = "users";
			};
			tailscale-api-key = {
				owner = "rishi";
				group = "users";
			};
			warranty-password = {
				owner = "rishi";
				group = "users";
			};
			warranty-secret-key = {
				owner = "rishi";
				group = "users";
			};
			newt-id = {};
			newt-secret = {};	
			duckdns_token = {
				owner = "acme";
				group = "acme";
			};
			cloudflare_token = {
				owner = "acme";
				group = "acme";
			};
			paperless-admin-pass = {
				owner = "paperless";
				group = "paperless";
			};
			restic_personal_bkp_pass = {};
			immich-api-key = {};
      zipline-secret = {
				owner = "rishi";
				group = "users";
			};
			resend-api-key = {};
    };
		
		templates = {
			"newt.env".content = ''
				NEWT_ID=${config.sops.placeholder.newt-id}
				NEWT_SECRET=${config.sops.placeholder.newt-secret}
			'';
		};
  };
}
