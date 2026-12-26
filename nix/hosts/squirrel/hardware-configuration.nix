# Hardware configuration for the squirrel host.
#
# This placeholder keeps the flake evaluable on other machines. Running
# bootstrap.sh on squirrel itself overwrites this file with the real output of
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
