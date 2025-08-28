{ config, pkgs, ... }:

{
  networking.networkmanager = {
	  enable = true;  
		dns = "default";
	};

	systemd.network.wait-online.enable = false;
	boot.initrd.systemd.network.wait-online.enable = false;

  services.tailscale.enable = true;
	systemd.services.tailscaled.after = [ "systemd-networkd-wait-online.service" ];

  networking.firewall = {
    enable = true;
    trustedInterfaces = [ "tailscale0" ];
    allowedUDPPorts = [ config.services.tailscale.port ];
  };

  networking.nameservers = [ "194.242.2.4#base.dns.mullvad.net" ];
  
  #services.resolved = {
    #enable = true;
    #dnssec = "false";
    #dnsovertls = "true";
    #fallbackDns = [ "1.1.1.1#cloudflare-dns.com" "1.0.0.1#cloudflare-dns.com" ];
    #domains = [ "~." ];
  #};

}
