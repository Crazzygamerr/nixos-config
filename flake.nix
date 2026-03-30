{
  description = "A simple NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    nixpkgs-small.url = "github:NixOS/nixpkgs/nixos-25.11-small";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    
    nixos-wsl.url = "github:nix-community/NixOS-WSL/main";
    sops-nix.url = "github:Mic92/sops-nix";
    nixos-hardware.url = "github:Crazzygamerr/nixos-hardware/acer-predator-helios";

    # home-manager, used for managing user configuration
    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      # The `follows` keyword in inputs is used for inheritance.
      # Here, `inputs.nixpkgs` of home-manager is kept consistent with
      # the `inputs.nixpkgs` of the current flake,
      # to avoid problems caused by different versions of nixpkgs.
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { 
    self, 
    nixpkgs, 
    nixpkgs-small, 
    nixpkgs-unstable, 
    nixos-wsl, 
    home-manager, 
    sops-nix, 
    nixos-hardware,
    disko,
    ... }@inputs: let 
    add-unstable-packages = final: _prev: {
      unstable = import nixpkgs-unstable {
        system = "x86_64-linux";
        config.allowUnfreePredicate = pkg: builtins.elem (nixpkgs.lib.getName pkg) [
          "minecraft-server"
        ];
      };
    };
  in {
    nixosConfigurations = {
      vikalpa-wsl = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          nixos-wsl.nixosModules.default
          {
            system.stateVersion = "24.11";
            wsl.enable = true;
            wsl.defaultUser = "rishi";
          }
          
          ./hosts/vikalpa-wsl
          
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;

            home-manager.users.rishi = import ./misc/tui-home-manager.nix;
          }
          
          sops-nix.nixosModules.sops										
        ];
      };

      vikshepa-shakti = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { 
          myTailscaleIp = "100.102.114.43";
        };
        modules = [
          ./hosts/vikshepa-shakti
          
          {
            users.users.rishi = {
              isNormalUser = true;
              description = "Rishi Balamurugan";
              extraGroups = [ "wheel" "networkmanager" "media" ];
            };
          }
          
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;

            home-manager.users.rishi = import ./misc/gui-home-manager.nix;
          }
          
          sops-nix.nixosModules.sops
          nixos-hardware.nixosModules.acer-predator-helios-300-ph315-51
          
          {
            nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (nixpkgs.lib.getName pkg) [
              "citrix-workspace"
              "discord"
              "steam" 
              "steam-unwrapped"
              "vscode-extension-github-copilot"
              "vscode-extension-github-copilot-chat"
              "zoom"
              "nvidia-x11"
              "nvidia-settings"
              "nvidia-persistenced"
            ];
          }

        ];					
      };
      
      akasha-nidhi = nixpkgs-small.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { 
          myTailscaleIp = "100.112.12.55";
        };
        modules = [
          ./hosts/akasha-nidhi
          
          {
            users.users.rishi = {
              isNormalUser = true;
              extraGroups = [ "wheel" "networkmanager" "media" ];
            };
          }
          
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;

            home-manager.users.rishi = import ./misc/tui-home-manager.nix;
          }
          
          sops-nix.nixosModules.sops
          
          {
            nixpkgs.config = {
              allowUnfreePredicate = pkg: builtins.elem (nixpkgs.lib.getName pkg) [
                "minecraft-server"
                "teamspeak-server"
              ];

              permittedInsecurePackages = [
                "jitsi-meet-1.0.8792"
              ];
            };	
            nixpkgs.overlays = [add-unstable-packages];
          }
        ];					
      };
      
			# wget -O- https://raw.githubusercontent.com/elitak/nixos-infect/master/nixos-infect | bash -x
      # nix run nixpkgs#nixos-anywhere -- --flake .#generic --generate-hardware-config nixos-generate-config ./hardware-configuration.nix root@<ip addr>
      megha-surangam = nixpkgs-unstable.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
					disko.nixosModules.disko
          ./hosts/megha-surangam/configuration.nix
          ./hosts/megha-surangam/hardware-configuration.nix
        ];
      };
      
      pulsing-supernova = nixpkgs-unstable.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/pulsing-supernova
          ./misc/common.nix
          
          sops-nix.nixosModules.sops
        ];
      };
      
      arcane-nebula = nixpkgs-small.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { 
          myTailscaleIp = "100.85.67.109";
        };
        modules = [
          # Import the previous configuration.nix we used,
          # so the old configuration file still takes effect
          ./hosts/arcane-nebula

          {
            users.users.rishi = {
              isNormalUser = true;
              extraGroups = [ "wheel" "networkmanager" "media" ];
            };
          }

          # make home-manager as a module of nixos
          # so that home-manager configuration will be deployed automatically when executing `nixos-rebuild switch`
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;

            home-manager.users.rishi = import ./misc/tui-home-manager.nix;
          }
          
          sops-nix.nixosModules.sops
        ];
      };
    };
  };
}
