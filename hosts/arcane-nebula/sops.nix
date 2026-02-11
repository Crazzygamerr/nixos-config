{
	sops = {
    age.keyFile = "/home/rishi/.config/sops/age/keys.txt";
    age.sshKeyPaths = [ "/home/rishi/.ssh/id_ed25519" ];
    
    defaultSopsFile = ../../secrets/arcane-nebula.yaml;
    secrets = {
			duckdns_token = {
				owner = "acme";
				group = "acme";
			};
    };
  };
}