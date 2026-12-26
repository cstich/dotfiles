{
  description = "Christoph's dotfiles: per-host NixOS configurations";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    # Replaces the old <nixos-unstable> channel imports in the modules.
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    # Secrets live outside this repository. Pulled in as a plain file input
    # so the flake stays pure-eval compatible (no gitignored symlink needed).
    secrets = {
      url = "path:/home/christoph/Secrets/secrets.nix";
      flake = false;
    };
    # Public keys only; referenced via keyFiles, which is read at eval time.
    authorizedKeys = {
      url = "path:/home/christoph/Secrets/authorized_keys";
      flake = false;
    };
  };

  outputs = { nixpkgs, nixpkgs-unstable, ... }@inputs:
    let
      system = "x86_64-linux";
      overlays = import ./nix/overlays.nix;
      # Each host keeps its own module under nix/hosts/<name>/.
      mkHost = name: nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {
          inherit inputs;
          unstable = import nixpkgs-unstable {
            inherit system overlays;
            config.allowUnfree = true;
          };
        };
        modules = [
          { nixpkgs.overlays = overlays; }
          ./nix/hosts/${name}
        ];
      };
    in
    {
      nixosConfigurations = {
        fox = mkHost "fox";
        marmot = mkHost "marmot";
        otter = mkHost "otter";
        squirrel = mkHost "squirrel";
      };
    };
}
