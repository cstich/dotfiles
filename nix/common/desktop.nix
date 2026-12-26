{ config, lib, pkgs, unstable, ... }:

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
       catt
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
       mpv
       nautilus
       peek
       qtpass
       seahorse
       transmission_4-gtk
       virtualbox
       veracrypt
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

    # greetd starts the session command right after PAM opens the session,
    # before logind has started the user manager and its D-Bus socket
    # (/run/user/<uid>/bus). niri-session then fails on every
    # `systemctl --user` call, exits immediately, and greetd bounces back
    # to the greeter. Shadow the niri.desktop session entry with one whose
    # Exec waits for the user bus before exec'ing the real niri-session.
    services.displayManager.sessionPackages = lib.mkForce [
      ((pkgs.writeTextDir "share/wayland-sessions/niri.desktop" ''
        [Desktop Entry]
        Name=Niri
        Comment=A scrollable-tiling Wayland compositor
        Exec=${
          pkgs.writeShellScript "niri-greetd-session" ''
            export XDG_RUNTIME_DIR="''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
            for _ in $(seq 1 100); do
              [ -S "$XDG_RUNTIME_DIR/bus" ] && break
              sleep 0.1
            done
            exec ${config.programs.niri.package}/bin/niri-session "$@"
          ''
        }
        Type=Application
        DesktopNames=niri
      '') // { providedSessions = [ "niri" ]; })
    ];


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
