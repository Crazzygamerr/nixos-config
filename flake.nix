{
  description = "A simple NixOS flake";

  inputs = {
    # NixOS official package source, using the nixos-24.11 branch here
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
    nixpkgs-small.url = "github:NixOS/nixpkgs/nixos-25.05-small";
		nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
		
		nixos-wsl.url = "github:nix-community/NixOS-WSL/main";
		sops-nix.url = "github:Mic92/sops-nix";
		
		disko = {
			url = "github:nix-community/disko";
			inputs.nixpkgs.follows = "nixpkgs";
		};

    # home-manager, used for managing user configuration
    home-manager = {
      url = "github:nix-community/home-manager/release-25.05";
      # The `follows` keyword in inputs is used for inheritance.
      # Here, `inputs.nixpkgs` of home-manager is kept consistent with
      # the `inputs.nixpkgs` of the current flake,
      # to avoid problems caused by different versions of nixpkgs.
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
		disko,
		... }@inputs: let 
		add-unstable-packages = final: _prev: {
			unstable = import nixpkgs-unstable {
				system = "x86_64-linux";
			};
		};
	in {
    nixosConfigurations = {
			vikalpa-wsl = nixpkgs-unstable.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          nixos-wsl.nixosModules.default
          {
            system.stateVersion = "24.11";
            wsl.enable = true;
						wsl.defaultUser = "rishi";
          }
					
					./nixos/vikalpa-wsl
					
					home-manager.nixosModules.home-manager
					{
						home-manager.useGlobalPkgs = true;
						home-manager.useUserPackages = true;

						home-manager.users.rishi = import ./nixos/vikalpa-wsl/home.nix;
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
					./nixos/vikshepa-shakti
					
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
				  
				  {
					  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (nixpkgs.lib.getName pkg) [
							"citrix-workspace"
              "discord"
							"steam" 
							"steam-unwrapped"
							"vscode-extension-github-copilot"
							"vscode-extension-github-copilot-chat"
							"zoom"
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
					./nixos/akasha-nidhi
					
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
              ];

						  permittedInsecurePackages = [
                "jitsi-meet-1.0.8043"
              ];
						};	
						nixpkgs.overlays = [add-unstable-packages];
					}
				];					
			};
			
			pulsing-supernova = nixpkgs-unstable.lib.nixosSystem {
				system = "x86_64-linux";
				modules = [
					./nixos/pulsing-supernova
					
					disko.nixosModules.disko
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
					./nixos/arcane-nebula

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
