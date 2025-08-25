{
	sops = {
    age.keyFile = "/home/rishi/.config/sops/age/keys.txt";
    age.sshKeyPaths = [ "/home/rishi/.ssh/id_ed25519" ];
    
    defaultSopsFile = ../../secrets/vikalpa-wsl.yaml;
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
    };
  };
}