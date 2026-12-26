#!/usr/bin/env bash
# Get the directory of the script
# https://stackoverflow.com/questions/242538/unix-shell-script-find-out-which-directory-the-script-file-resides
SCRIPT=$(readlink -f "$0")
SCRIPTPATH=$(dirname "$SCRIPT")

ln -sf $SCRIPTPATH/bin ~/.local/bin
ln -sf $SCRIPTPATH/config/zsh/zshrc ~/.zshrc
rm ~/.config/fish -rf
ln -sf $SCRIPTPATH/config/fish ~/.config/
ln -sf $SCRIPTPATH/config/git/gitconfig ~/.gitconfig
ln -sf $SCRIPTPATH/config/tmux/tmux.conf ~/.tmux.conf
ln -sf $SCRIPTPATH/config/helix ~/.config/
ln -sf $SCRIPTPATH/config/nvim ~/.config/
ln -sf $SCRIPTPATH/config/kitty ~/.config/
rm ~/.config/bat -rf
ln -sf $SCRIPTPATH/config/bat ~/.config/
rm ~/.config/foot -rf
ln -sf $SCRIPTPATH/config/foot ~/.config/
rm ~/.config/niri -rf
ln -sf $SCRIPTPATH/config/niri/$HOSTNAME/ ~/.config/niri
ln -sf $SCRIPTPATH/config/euporie ~/.config/
rm ~/.config/k9s -rf
ln -sf $SCRIPTPATH/config/k9s ~/.config/
ln -sf $SCRIPTPATH/direnvrc ~/.direnvrc
rm ~/.config/powerline-go -rf
ln -sf $SCRIPTPATH/config/powerline-go ~/.config/
rm ~/.config/fuzzel -rf
ln -sf $SCRIPTPATH/config/fuzzel ~/.config/

# Import the key for pass
if command -v pass &> /dev/null
then
    gpg --import .symlinks/secrets/pass.asc
    pass init C09DE06BAC95A4D9
    # Remove any GPG config that sits in the home directory
    rm ~/.gnupg/gpg-agent.conf
fi

# Setup the rclone.conf for otter
if command -v rclone &> /dev/null
then
    mkdir -p ~/.config/rclone/
    ln -sf /home/$USER/Secrets/rclone.conf ~/.config/rclone/rclone.conf
fi

if [[ -e /etc/NIXOS ]]; then
    # NixOS is configured through the flake in this repo. Each host has its
    # own module under nix/hosts/$HOSTNAME/.
    # Refresh the hardware configuration from this machine.
    cp /etc/nixos/hardware-configuration.nix "$SCRIPTPATH/nix/hosts/$HOSTNAME/hardware-configuration.nix"
    # Remove leftovers from the old channel-based setup.
    if [[ -L /etc/nixos/configuration.nix ]]; then
        sudo rm /etc/nixos/configuration.nix
    fi
    rm -f ~/.config/nixpkgs
    echo "Apply the NixOS configuration for this host ($HOSTNAME) with:"
    echo "sudo nixos-rebuild switch --flake $SCRIPTPATH#$HOSTNAME"
fi
