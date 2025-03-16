{ ... }: let
	user = "jellyfin";
	configDir = "/var/lib/jellyfin";
in {
	users.groups.jellyfin = {};
  users.users.jellyfin = {
    group = user;
    home = configDir;
    isSystemUser = true;
  };

  system.activationScripts.setJellyfinDir = ''
    mkdir -p ${configDir}
    chown -R ${user}:${user} ${configDir}
  '';
	
  services.jellyfin.enable = true;
}
