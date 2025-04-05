{
  description = "A simple NixOS flake";

  inputs = {
    # NixOS official package source, using the nixos-24.11 branch here
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11-small";
		nixos-wsl.url = "github:nix-community/NixOS-WSL/main";

    # home-manager, used for managing user configuration
    home-manager = {
      url = "github:nix-community/home-manager/release-24.11";
      # The `follows` keyword in inputs is used for inheritance.
      # Here, `inputs.nixpkgs` of home-manager is kept consistent with
      # the `inputs.nixpkgs` of the current flake,
      # to avoid problems caused by different versions of nixpkgs.
      inputs.nixpkgs.follows = "nixpkgs";
    };

		sops-nix.url = "github:Mic92/sops-nix";
  };

  outputs = { self, nixpkgs, nixos-wsl, home-manager, ... }@inputs: let
	  pkgs = import nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; };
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
					
					./nixos/vikalpa-wsl
					
					
					home-manager.nixosModules.home-manager
					{
						home-manager.useGlobalPkgs = true;
						home-manager.useUserPackages = true;

						home-manager.users.rishi = import ./home-manager;

					  home-manager.sharedModules = [
	            inputs.sops-nix.homeManagerModules.sops
	          ];
					}
        ];
      };
			
			akasha-nidhi = nixpkgs.lib.nixosSystem {
				system = "x86_64-linux";
				specialArgs = { pkgs = pkgs; };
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

						home-manager.users.rishi = import ./home-manager;

					  home-manager.sharedModules = [
	            inputs.sops-nix.homeManagerModules.sops
	          ];
					}
				];					
			};
			
			arcane-nebula = nixpkgs.lib.nixosSystem {
				system = "x86_64-linux";
				modules = [
					# Import the previous configuration.nix we used,
					# so the old configuration file still takes effect
					./nixos/arcane-nebula

					{
						security.sudo.execWheelOnly = true;
						nix.settings.allowed-users = [ "@wheel" ];

						# Restrict core dump files
						security.pam.loginLimits = [
							{
								domain = "*";
								item = "core";
								type = "hard";
								value = "0";
							}
						];

						boot.kernel.sysctl = { 
							# Only allow root to access core dumps 
							"fs.suid_dumpable" = 0; 

							# Limit overflow exploits
							"kernel.randomize_va_space" = 2;
						};

						users.groups = {
						  podman = { };
						  media.members = [ "jellyfin" "pinchflat" ];
						  pinchflat = { }; 
							silverbullet = { };
				    };
						users.users = {
						  rishi = {
							  isNormalUser = true;
							  extraGroups = [ "wheel" "networkmanager" "media" ];
						  };
              pinchflat = {
							  group = "pinchflat";
                isSystemUser = true;
              };
							silverbullet = {
							  group = "silverbullet";
                isSystemUser = true;
              };
            };
					}

					# make home-manager as a module of nixos
					# so that home-manager configuration will be deployed automatically when executing `nixos-rebuild switch`
					home-manager.nixosModules.home-manager
					{
						home-manager.useGlobalPkgs = true;
						home-manager.useUserPackages = true;

						home-manager.users.rishi = import ./nixos/home-manager;
					}

	#					home-manager.sharedModules = [
	#    inputs.sops-nix.homeManagerModules.sops
	#  ];
				];
			};
		};
  };
}
