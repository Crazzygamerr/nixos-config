{ config, ... }: 
{
	services.grafana = {
	  enable = true;
		settings.server = {
		  http_port = 7000;
			http_addr = "100.112.12.55";
		};
		provision = {
      enable = true;
      datasources.settings.datasources = [
        {
          name = "Prometheus";
          type = "prometheus";
          access = "proxy";
          url = "http://127.0.0.1:${toString config.services.prometheus.port}";
        }
        {
          name = "Loki";
          type = "loki";
          access = "proxy";
          url = "http://127.0.0.1:9100";
        }
      ];
    };
	};
}