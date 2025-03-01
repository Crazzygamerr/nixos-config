{ config, lib, pkgs, ... }:
{
    # boot.kernelPackages = mkDefault pkgs.linuxPackages_hardened;

    nix.settings.allowed-users = mkDefault [ "@users" ];

    environment.memoryAllocator.provider = mkDefault "scudo";
    environment.variables.SCUDO_OPTIONS = mkDefault "ZeroContents=1";

    # security.lockKernelModules = mkDefault true;

    # security.protectKernelImage = mkDefault true;

    # security.allowSimultaneousMultithreading = mkDefault false;

    # security.forcePageTableIsolation = mkDefault true;
	
}
