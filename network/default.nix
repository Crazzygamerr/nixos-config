{ config, pkgs, ... }:

{
	
	networking.hostName = "akasha-nidhi"; # Define your hostname.

  networking.networkmanager.enable = true;  # Easiest to use and most distros use this by default.

  environment.systemPackages = [ pkgs.tailscale ];

  services.tailscale.enable = true;
	systemd.services.tailscaled.after = [ "systemd-networkd-wait-online.service" ];

  systemd.services.tailscale-autoconnect = {
    description = "Automatic connection to Tailscale";
    
    after = [ "network-pre.target" "tailscale.service" ];
    wants = [ "network-pre.target" "tailsacle.service" ];
    wantedBy = [ "multi-user.target" ];

    serviceConfig.Type = "oneshot";

    script = with pkgs; ''
      # Wait for tailscaled to settle
      sleep 2

      status="$(${tailscale}/bin/tailscale status -json | ${jq}/bin/jq -r .BackendState)"
      if [ $status = "Running" ]; then
        exit 0
      fi

      ${tailscale}/bin/tailscale up
    '';

  };

  networking.firewall = {
    
    enable = true;
    
    trustedInterfaces = [ "tailscale0" ];
    
    allowedUDPPorts = [ config.services.tailscale.port ];

  };

  networking.nameservers = [ "194.242.2.4#base.dns.mullvad.net" ];
  
  services.resolved = {
    enable = true;
    dnssec = "true";
    dnsovertls = "true";
    fallbackDns = [ "1.1.1.1#cloudflare-dns.com" "1.0.0.1#cloudflare-dns.com" ];
    domains = [ "~." ];
  };

}
