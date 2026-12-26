# Hardware configuration for the otter host.
#
# This placeholder keeps the flake evaluable on other machines. Running
# bootstrap.sh on otter itself overwrites this file with the real output of
# `nixos-generate-config` (copied from /etc/nixos/hardware-configuration.nix).
{ config, lib, pkgs, modulesPath, ... }:

{
  imports = [ ];

  boot.initrd.availableKernelModules = [ ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ ];
  boot.extraModulePackages = [ ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}
