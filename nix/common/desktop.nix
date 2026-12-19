{config, lib, pkgs, ...}:

let
  unstable = import <nixos-unstable> { config = { allowUnfree = true; }; };
in

{

  imports = [
  ];

  config = {
 
    environment.systemPackages = with pkgs; [

      # Dependencies for Niri/DMS
      adw-gtk3              
      glib                  

       # Themes
       arc-theme
       arc-icon-theme
       papirus-icon-theme    
       materia-theme
       lxappearance
       pantheon.elementary-icon-theme
       
       # Deskotp things
       alacritty
       dconf
       dconf-editor
       discord
       dux-calendar
       unstable.displaycal
       evince
       firefox
       file-roller
       foot
       fuzzel
       jq
       gnome-text-editor
       google-chrome
       gparted
       git-filter-repo
       kupfer
       kitty
       lapce
       libreoffice
       meld
       nautilus
       peek
       qtpass
       seahorse
       transmission_4-gtk
       virtualbox
       veracrypt
       unstable.vlc
       unstable.wezterm
       wl-clipboard

       # Sound settings
       pavucontrol 

       # Nix things
       direnv
       nix-direnv

       # Styling of QT 5 apps
       libsForQt5.qtstyleplugins
       libsForQt5.qtstyleplugin-kvantum 
       libsForQt5.qt5ct
      
       # RDP client
       remmina

       # containers
       distrobox

       # As we are using niri we need a way to run xwayland outside the composer
       xwayland-satellite
      ];
      
    # Enable touchpad support.
    services.libinput.enable = true;

    # Enable Dank Linux
    programs.dux-shell = {
      enable = true;
      systemd.enable = true;
    };
    programs.niri.enable = true;
    services.displayManager.dux-greeter = {
      enable = true;
      compositor.name = "niri";
    };


    # Docker
    virtualisation.docker.enable = true;
    users.extraGroups.docker.members = [ "christoph" ];
 
    # rtkit is optional but recommended
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true; # if not already enabled
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      # If you want to use JACK applications, uncomment this
      #jack.enable = true;
    };

    # Steam is a funny program to install
    programs.steam = {
      enable = true;
      package = pkgs.steam.override { extraArgs = "-system-composer"; };
    };
    programs.ssh.enableAskPassword = false;

    # Allow flatpaks
    services.flatpak.enable = true;

    services.xserver.wacom.enable = true;

    # Nix-direnv config
    nix.extraOptions = ''
      keep-outputs = true
      keep-derivations = true
    '';
    environment.pathsToLink = [
      "/share/nix-direnv"
    ];
    };
}
