# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./hosts.nix
    ];

  # Use the GRUB 2 boot loader.
  boot.loader.grub.enable = true;
  # Define on which hard drive you want to install Grub.
  boot.loader.grub.device = "/dev/sda"; # or "nodev" for efi only

  networking.hostName = "arcane-nebula"; # Define your hostname.
  # Pick only one of the below networking options.
  networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  # networking.networkmanager.enable = true;  # Easiest to use and most distros use this by default.

  # Set your time zone.
  time.timeZone = "America/New_York";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  # i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  # };

  systemd.sleep.extraConfig = ''
    AllowSuspend=no
    AllowHibernation=no
    AllowHybridSleep=no
    AllowSuspendThenHibernate=no
  '';

  # Enable the X11 windowing system.
  # services.xserver.enable = true;

  # Configure keymap in X11
  # services.xserver.xkb.layout = "us";
  # services.xserver.xkb.options = "eurosign:e,caps:escape";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # virtualisation.docker.enable = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    jq
    git
    jellyfin
    jellyfin-web
    jellyfin-ffmpeg
    komga
    homepage-dashboard
    glances
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  services.jellyfin.enable = true;

  services.komga.enable = true;

  services.glances = {
    enable = true;
    extraArgs = [
      "--webserver"
      # "--disable-webui"
    ];     
  };

  services.homepage-dashboard = {
    enable = true;

    widgets = [
      {
        greeting = {
          text_size = "md";
	  text = "Welcome back, Rishi"
        };
      }
      {
        search = {
          provider = "duckduckgo";
          target = "_blank";
        };
      }
      # Use a secrets file to enter the latitude and longitude
      #{
        #openmeteo = {
	  #latitude = "";
	  #longitude = "";
	  #units = "metric";
	  #cache = 1;
	#};               
      #}
      {
        datetime = {
	  text_size = "md";
	  format = {
	    timeStyle = "short";
	    dateStyle = "short";
	  };
	};
      }
    ];

    settings = {
      layout = {
        "arcane-nebula" = {
	  style = "row";
	  columns = 3;
	};
      };
    };

    services = [
      {
        "arcane-nebula" = let
          glancesUrl = "http://arcane-nebula:61208";
        in [
	  {
# 	    System = {
# 	      icon = "mdi-server";
# 	      ping = "https://100.85.67.109";
# 	      statusStyle = "dot";
#               widget = {
#                 type = "glances";
#                 url = glancesUrl;
#                 metric = "info";
# 		version = "4";
#               };
# 	    };
# 	  }
          {
            "CPU" = {
              widget = {
                type = "glances";
                url = glancesUrl;
                metric = "cpu";
		version = "4";
              };
            };
          }
          {
            "RAM" = {
              widget = {
                type = "glances";
                url = glancesUrl;
                metric = "memory";
		version = "4";
              };
            };
          }
          {
            "Processes" = {
              widget = {
                type = "glances";
                url = glancesUrl;
                metric = "process";
		version = "4";
              };
            };
          }
	  {
            "Network" = {
              widget = {
                type = "glances";
                url = glancesUrl;
                metric = "network:wlp9s0b1";
	        version = "4";
              };
            };
          }
          {
            "Hard Disk" = {
              widget = {
                type = "glances";
                url = glancesUrl;
                metric = "fs:/";
 	        version = "4";
              };
            };
          }
          {
            "CPU Temp" = {
              widget = {
                type = "glances";
                url = glancesUrl;
                metric = "sensor:CPU";
 	        version = "4";
              };
            };
          }
        ];
      }
    ];
  };

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  system.copySystemConfiguration = false;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "24.11"; # Did you read the comment?

}

