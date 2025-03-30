{ config, ... }: {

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

  services.prometheus = {
	  enable = true;
    port = 7100;
    exporters = {
      node = {
        enable = true;
        enabledCollectors = [ "systemd" ];
        port = 7101;
      };
    };
			scrapeConfigs = [
      {
        job_name = "adbhuta";
        static_configs = [{
          targets = [ "127.0.0.1:${toString config.services.prometheus.exporters.node.port}" ];
        }];
      }
    ];
  };

	services.loki = {
    enable = true;
		configFile = ./loki-local-config.yaml;
  };

	services.promtail = {
    enable = true;
    configuration = {
      server = {
        http_listen_port = 9031;
        grpc_listen_port = 0;
      };
      positions = {
        filename = "/tmp/positions.yaml";
      };
      clients = [{
        url = "http://127.0.0.1:9100/loki/api/v1/push";
      }];
      scrape_configs = [{
        job_name = "journal";
        journal = {
          max_age = "12h";
          labels = {
            job = "systemd-journal";
            host = "akasha-nidhi";
          };
        };
        relabel_configs = [{
          source_labels = [ "__journal__systemd_unit" ];
          target_label = "unit";
        }];
      }];
    };
    # extraFlags
  };
}
