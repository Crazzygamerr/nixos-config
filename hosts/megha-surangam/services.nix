{ config, ... }: {
	
	# TODO: put the secret into the env file
	# Hardcoding for now, since there is no licenseKey and OIDC
	environment.etc."secrets/pangolin.env".text = ''
		SERVER_SECRET=CbxW8xxemvGIK2vCD0BG05ZHJrs7LS73
	'';
	
	services.pangolin = {
		enable = true;
		openFirewall = true;
		dnsProvider = "cloudflare";
		baseDomain = "griha-yantra.com";
		letsEncryptEmail = "rishi.securely514@passmail.net";
		environmentFile = "/etc/secrets/pangolin.env";
		settings = {
			gerbil = {
				# start_port = 51820;
    		base_endpoint = "pangolin.griha-yantra.com";
			};
			app = {
    		dashboard_url = "https://pangolin.griha-yantra.com";
			};
			domains = {
    		domain1 = {
					base_domain = "griha-yantra.com";
					cert_resolver = "letsencrypt";
				};
			};
			# email = {
			# 	smtp_server = "smtp.resend.com";
			# 	smtp_port = 587;
			# 	no_reply = "no-reply-pangolin@mail.griha-yantra.com";
			# }
			flags = {
				disable_signup_without_invite = true;
				disable_user_create_org = true;
				allow_raw_resources = true;
			};
		};
	};
}