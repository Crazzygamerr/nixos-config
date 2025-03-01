{ config, lib, pkgs, ... }:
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
	
	boot.kernelPackages = mkDefault pkgs.linuxPackages_hardened;

	nix.settings.allowed-users = mkDefault [ "@users" ];

	environment.memoryAllocator.provider = mkDefault "scudo";
	environment.variables.SCUDO_OPTIONS = mkDefault "ZeroContents=1";

	security.lockKernelModules = mkDefault true;

	security.protectKernelImage = mkDefault true;

	security.allowSimultaneousMultithreading = mkDefault false;

	security.forcePageTableIsolation = mkDefault true;
	
}
