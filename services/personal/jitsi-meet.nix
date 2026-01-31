{ lib, ... }: {
  services = {
		nginx.virtualHosts."jitsi.griha-yantra.com" = {		
		  enableACME = lib.mkForce false;
      useACMEHost = "griha-yantra.com";
		};	

    jitsi-meet = {
	    enable = true;
		  hostName = "jitsi.ts.griha-yantra.com";
		  jicofo.enable = true;
			prosody = {
			  enable = true;
				lockdown = true;
			};	
			excalidraw = {
			  enable = true;
			  port = 5001;
			};
			videobridge.enable = true;
	  };

	};
}
