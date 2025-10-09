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
	
	boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_hardened;

	environment.memoryAllocator.provider = lib.mkDefault "scudo";
	environment.variables.SCUDO_OPTIONS = lib.mkDefault "ZeroContents=1";

	security.lockKernelModules = lib.mkDefault true;

	security.protectKernelImage = lib.mkDefault true;

	security.allowSimultaneousMultithreading = lib.mkDefault false;

	security.forcePageTableIsolation = lib.mkDefault true;
	
}
