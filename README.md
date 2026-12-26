# Nix Config
My hodgepodge of config files for a nix machine

## Setup
Use './bootstrap.sh' to setup up the correct symlinks on a nix machine. Depends on the correct hostname to be set.

## NixOS flake
The NixOS configuration lives in `flake.nix` at the root of this repo. Each host has its own module under `nix/hosts/<hostname>/` (including its `hardware-configuration.nix`, which `bootstrap.sh` refreshes from `/etc/nixos` on the host itself).

On a NixOS machine, after running `./bootstrap.sh`, apply the configuration with:

    sudo nixos-rebuild switch --flake ~/dotfiles#$HOSTNAME

The first run needs `nix flake lock` (or any flake command) to create `flake.lock`. Secrets are pulled in via the `secrets` path input (`/home/christoph/Secrets/secrets.nix`), so no symlink into this repo is needed anymore.

## Hostnames
- Fox: Router
- Marmot: PC
- Otter: Server
- Squirrel: T450
