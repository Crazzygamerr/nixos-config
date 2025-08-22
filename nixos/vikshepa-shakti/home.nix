{ config, pkgs, ... }:
{
  home.username = "rishi"; 
  home.homeDirectory = "/home/rishi";

  home.packages = with pkgs; [
    vim
    wget
    brave

    git
    git-credential-manager

		nixfmt-rfc-style

    # neofetch
    nnn # terminal file manager

    # archives
    zip
    xz
    unzip
    # p7zip

    # utils
    # ripgrep # recursively searches directories for a regex pattern
    # jq # A lightweight and flexible command-line JSON processor
    # yq-go # yaml processor https://github.com/mikefarah/yq
    # eza # A modern replacement for ‘ls’
    fzf # A command-line fuzzy finder

    # networking tools
    # mtr # A network diagnostic tool
    # iperf3
    dnsutils  # `dig` + `nslookup`
    # ldns # replacement of `dig`, it provide the command `drill`
    # aria2 # A lightweight multi-protocol & multi-source command-line download utility
    # socat # replacement of openbsd-netcat
    # nmap # A utility for network discovery and security auditing
    # ipcalc  # it is a calculator for the IPv4/v6 addresses

    # misc
    # cowsay
    # file
    which
    tree
    # gnused
    # gnutar
    # gawk
    # zstd
    # gnupg

    # nix related
    #
    # it provides the command `nom` works just like `nix`
    # with more details log output
    nix-output-monitor

    # productivity
    # hugo # static site generator
    glow # markdown previewer in terminal

    # btop  # replacement of htop/nmon
    iotop # io monitoring
    iftop # network monitoring

    # system call monitoring
    strace # system call monitoring
    ltrace # library call monitoring
    lsof # list open files

    # system tools
		lynis
    # sysstat
    # lm_sensors # for `sensors` command
    # ethtool
    # pciutils # lspci
    # usbutils # lsusb
		
		sops
		
		brave
		
		alsa-oss # For minecraft
		prismlauncher
		
		discord
		signal-desktop
		hexchat
		
    nicotine-plus
		jellyfin-tui
		jellyfin-media-player
		vlc
		
		proton-pass
		protonvpn-cli
		protonvpn-gui
		protonmail-bridge
		protonmail-desktop
		
		logseq
		nautilus
		yazi
		
		syncthing
		tailscale
		nextcloud-client

    (pkgs.writeShellApplication {
      name = "pux";
      runtimeInputs = [ pkgs.tmux ];
      text = ''
        PRJ="''$(zoxide query -i)"
        echo "Launching tmux for ''$PRJ"
        set -x
        cd "''$PRJ" && \
          exec tmux -S "''$PRJ".tmux attach
      '';
    })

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

  programs.git = {
    enable = true;
    userName = "mystic-neutron";
    userEmail = "rishi_subra@proton.me";
    extraConfig = {
      init.defaultBranch = "main";
	  push.autoSetupRemote = true;
    };
  };

# starship - an customizable prompt for any shell
  programs.starship = {
    enable = false;
    # custom settings
    settings = {
      add_newline = false;
      aws.disabled = true;
      gcloud.disabled = true;
      line_break.disabled = true;
    };
  };

# alacritty - a cross-platform, GPU-accelerated terminal emulator
  programs.alacritty = {
    enable = false;
    # custom settings
    settings = {
      env.TERM = "xterm-256color";
      font = {
        size = 12;
        draw_bold_text_with_bright_colors = true;
      };
      scrolling.multiplier = 5;
      selection.save_to_clipboard = true;
    };
  };

  programs.bash = {
    enable = true;
    enableCompletion = true;
    # TODO add your custom bashrc here
    bashrcExtra = ''
      export PATH="$PATH:$HOME/bin:$HOME/.local/bin:$HOME/go/bin"
      umask 0077
    '';
  };

  programs.zoxide.enable = true;

  programs.tmux = {
    enable = true;
    # shortcut = "a";
    # aggressiveResize = true; -- Disabled to be iTerm-friendly
    baseIndex = 1;
    newSession = true;
    # Stop tmux+escape craziness.
    escapeTime = 0;
    # Force tmux to use /tmp for sockets (WSL2 compat)
    # secureSocket = false;

    plugins = with pkgs; [
      tmuxPlugins.better-mouse-mode
    ];

    extraConfig = ''
      # https://old.reddit.com/r/tmux/comments/mesrci/tmux_2_doesnt_seem_to_use_256_colors/
      set -g default-terminal "xterm-256color"
      set -ga terminal-overrides ",*256col*:Tc"
      set -ga terminal-overrides '*:Ss=\E[%p1%d q:Se=\E[ q'
      set-environment -g COLORTERM "truecolor"

      # Mouse works as expected
      set-option -g mouse on
      # easy-to-remember split pane commands
      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"
      bind c new-window -c "#{pane_current_path}"
    '';
  };

  programs.neovim = {
    enable = true;
    extraConfig = ''
      set number relativenumber
      set tabstop=2
    '';
    viAlias = true;
    vimAlias = true;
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
