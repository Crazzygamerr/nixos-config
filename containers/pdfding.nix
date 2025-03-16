{
  config,
  pkgs,
  ...
}: let
  configDir = "/var/lib/pdfding";
	mediaDir = "/srv/media/pdf";
in {
	
	virtualisation.oci-containers.containers.pdfding = {
		image = "docker.io/mrmn/pdfding:v1.1.0";
		# autoStart = true;
		# user = "994:992";
		environment = {
		  HOST_NAME = "pdfding.griha-yantra.duckdns.org,akasha-nidhi.rove-adhara.ts.net,100.112.12.55";
			DEFAULT_THEME = "dark";
			CONSUME_ENABLE = "TRUE";
			SECRET_KEY = "vZsWW9KgVgNky9j9Nxhx";
			CSRF_COOKIE_SECURE = "FALSE";
			SESSION_COOKIE_SECURE = "FALSE";
		};
		volumes = [
			"${configDir}/db:/home/nonroot/pdfding/db"
			"${configDir}/consume:/home/nonroot/pdfding/consume"
			"${mediaDir}:/home/nonroot/pdfding/media"
		];
		ports = [
			"100.112.12.55:8000:8000"
		];
		#extraOptions = [
			#"--umask=007"
		#];
	};
}
