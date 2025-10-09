{ config, ... }: let
  homeDir = config.home-manager.users.rishi.home.homeDirectory;
in {
  sops = {
    age.keyFile = "${homeDir}/.config/sops/age/keys.txt";
    age.sshKeyPaths = [ "${homeDir}/.ssh/id_ed25519" ];
    
    defaultSopsFile = ../../secrets/akasha-nidhi.yaml;
    secrets = {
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
			zipline-secret = {
				owner = "rishi";
				group = "users";
			};
			newt-secret = {
				owner = "rishi";
				group = "users";
			};
    };
  };
}