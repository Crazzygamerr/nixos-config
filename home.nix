{ config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  home.username = "rishi";
  home.homeDirectory = "/home/rishi";

  home.packages = with pkgs; [

    git-credential-manager

    # neofetch
    nnn # terminal file manager

    # archives
    zip
    xz
    unzip
    # p7zip

    # utils
    # ripgrep # recursively searches directories for a regex pattern
    jq # A lightweight and flexible command-line JSON processor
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
    # sysstat
    # lm_sensors # for `sensors` command
    # ethtool
    # pciutils # lspci
    # usbutils # lsusb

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

  programs.git = {
    enable = true;
    userName = "mystic-neutron";
    userEmail = "rishi_subra@proton.me";
    extraConfig = {
      init.defaultBranch = "main";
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

#  programs.neovim = {
#    enable = true;
#    extraConfig = ''
#      set number relativenumber
#    '';
#    viAlias = true;
#    vimAlias = true;
#  };

  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    # Performance
    performance = {
      byteCompileLua.enable = true;
      combinePlugins.enable = true;
    };

    globals.mapleader = " ";

    opts = {
      tabstop = 4;
      softtabstop = 4;
      shiftwidth = 4;
      showbreak = "󰘍 ";
    };

    # Disables the mouse from messing with cursor
    extraConfigLua = ''
      vim.opt.mouse=""
    '';

    colorschemes.catppuccin = {
      enable = true;
      settings.flavour = "mocha";
    };

    plugins = {
      fugitive.enable = true;

      lualine = {
        enable = true;
        settings = {
          optionstheme = "horizon";
          settings.options.disabled_filetypes =
            let
              disabled = [
                "NvimTree"
                "NVimTree"
                "NvimTree_1 "
                "toggleterm"
              ];
            in
            {
              statusline = disabled;
              winbar = disabled;
            };
        };
      };

      which-key = {
        enable = true;
      };

      bufferline = {
        enable = true;
        settings.options = {
          buffer_close_icon = null;
          close_icon = null;
          always_show_bufferline = false;
          separator_style = "slant";
          diagnostics = "nvim_lsp";
          offsets = [
            { filetype = "NvimTree"; }
            { text = "File Explorer"; }
            { highlight = "Directory"; }
            { separator = true; }
          ];
        };
      };

      toggleterm = {
        enable = true;
        settings.float_opts.border = "curved";
      };

      nvim-tree = {
        enable = true;
        git = {
          enable = true;
          ignore = false;
        };
        renderer = {
          highlightGit = true;
          rootFolderLabel = false;
          indentMarkers = {
            enable = true;
            icons = {
              bottom = "─";
              edge = "│";
              corner = "╰";
            };
          };
          icons = {
            glyphs = {
              default = "󰈚 ";
              folder = {
                default = " ";
                empty = " ";
                emptyOpen = " ";
                open = " ";
                symlink = " ";
              };
              git = {
                unmerged = "";
              };
            };
          };
        };
        view.side = "right";
        hijackCursor = true;
      };

      bufdelete.enable = true; # Replacement for bdelete that keeps windows intact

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
