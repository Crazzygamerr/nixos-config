{ config, pkgs, ... }:
{
  # Need the tui configuration as well to have shell env uniformity
  imports = [
    ./tui-home-manager.nix
  ];

  home.username = "rishi"; 
  home.homeDirectory = "/home/rishi";

  home.packages = with pkgs; [
    # Formatters
		nixfmt-rfc-style
		
    # Minecraft
		alsa-oss 
		prismlauncher

    # Media
		hexchat
		nicotine-plus
		jellyfin-tui
		# jellyfin-media-player # Depends on qtwebengine5 which is EOL and needs to be updated
		vlc

		# Media editing
		obs-studio
		audacity

		# Commented due to usage of insecure qtwebengine
		# openshot-qt
		
    # Proton Suite
		proton-pass
		protonvpn-gui
		protonmail-bridge
		protonmail-desktop
		
    # Utility
		logseq
		nautilus
		yazi
		copyq
		libreoffice-qt6
		onlyoffice-desktopeditors

		bitwarden-desktop
		nmap
		wireshark
		
		syncthing
		tailscale
		nextcloud-client

		brave
		tor-browser
		
		discord
		signal-desktop
		
		zoom-us

		# Broken due to webkit
		# https://github.com/NixOS/nixpkgs/commit/899fd8a26cb3974bdd63caed554e47c8858e20f7
		# citrix_workspace

		steam

  ];
	
	programs.firefox = let
    lock-false = {
      Value = false;
      Status = "locked";
    };
    lock-true = {
      Value = true;
      Status = "locked";
    };
  in{
		enable = true;
		languagePacks = [ "en-US" ];

		/* ---- POLICIES ---- */
		# Check about:policies#documentation for options.
		policies = {
			DisableTelemetry = true;
			DisableFirefoxStudies = true;
			EnableTrackingProtection = {
				Value= true;
				Locked = true;
				Cryptomining = true;
				Fingerprinting = true;
			};
			DisablePocket = true;
			DisableFirefoxAccounts = true;
			DisableAccounts = true;
			DisableFirefoxScreenshots = true;
			OverrideFirstRunPage = "";
			OverridePostUpdatePage = "";
			DontCheckDefaultBrowser = true;
			DisplayBookmarksToolbar = "newtab"; # alternatives: "always" or "newtab"
			DisplayMenuBar = "always"; # alternatives: "always", "never" or "default-on"
			SearchBar = "unified"; # alternative: "separate"

			/* ---- EXTENSIONS ---- */
			# Check about:support for extension/add-on ID strings.
			# Valid strings for installation_mode are "allowed", "blocked",
			# "force_installed" and "normal_installed".
			ExtensionSettings = {
				"*".installation_mode = "blocked"; # blocks all addons except the ones specified below
				# uBlock Origin:
				"uBlock0@raymondhill.net" = {
					install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
					installation_mode = "force_installed";
				};
				# Privacy Badger:
				"jid1-MnnxcxisBPnSXQ@jetpack" = {
					install_url = "https://addons.mozilla.org/firefox/downloads/latest/privacy-badger17/latest.xpi";
					installation_mode = "force_installed";
				};
				"extension@one-tab.com" = {
					install_url = "https://addons.mozilla.org/firefox/downloads/latest/onetab/latest.xpi";
					installation_mode = "force_installed";
				};
				"78272b6fa58f4a1abaac99321d503a20@proton.me" = {
					install_url = "https://addons.mozilla.org/firefox/downloads/latest/proton-pass/latest.xpi";
					installation_mode = "force_installed";
				};
				"{d7742d87-e61d-4b78-b8a1-b469842139fa}" = {
					install_url = "https://addons.mozilla.org/firefox/downloads/latest/vimium-ff/latest.xpi";
					installation_mode = "force_installed";
				};
			};

			/* ---- PREFERENCES ---- */
			# Check about:config for options.
			Preferences = { 
				"browser.contentblocking.category" = { Value = "strict"; Status = "locked"; };
				"extensions.pocket.enabled" = lock-false;
				"extensions.screenshots.disabled" = lock-true;
				"browser.topsites.contile.enabled" = lock-false;
				"browser.formfill.enable" = lock-false;
				"browser.search.suggest.enabled" = lock-false;
				"browser.search.suggest.enabled.private" = lock-false;
				"browser.urlbar.suggest.searches" = lock-false;
				"browser.urlbar.showSearchSuggestionsFirst" = lock-false;
				"browser.newtabpage.activity-stream.feeds.section.topstories" = lock-false;
				"browser.newtabpage.activity-stream.feeds.snippets" = lock-false;
				"browser.newtabpage.activity-stream.section.highlights.includePocket" = lock-false;
				"browser.newtabpage.activity-stream.section.highlights.includeBookmarks" = lock-false;
				"browser.newtabpage.activity-stream.section.highlights.includeDownloads" = lock-false;
				"browser.newtabpage.activity-stream.section.highlights.includeVisited" = lock-false;
				"browser.newtabpage.activity-stream.showSponsored" = lock-false;
				"browser.newtabpage.activity-stream.system.showSponsored" = lock-false;
				"browser.newtabpage.activity-stream.showSponsoredTopSites" = lock-false;
			};
		};
	};

	programs.vscode = {
    enable = true;
    package = pkgs.vscodium;
    profiles.default.extensions = with pkgs.vscode-extensions; [
      # vscodevim.vim
      yzhang.markdown-all-in-one
			github.copilot
			github.copilot-chat
			ms-python.python
			jnoortheen.nix-ide
			christian-kohler.path-intellisense
    ];
  };

  systemd.user.services.copyq = {
    Unit = {
      Description = "CopyQ";
    };
    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
    Service = {
    #   Environment = "PATH=/run/wrappers/bin:/etc/profiles/per-user/root/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin";
      ExecStart = "${pkgs.copyq}/bin/copyq";
      RemainAfterExit = true;
    };
  };

  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "24.11";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
