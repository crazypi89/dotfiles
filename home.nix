{ config, pkgs, lib, unstable-pkgs, isGnome, ... }:

{
  # Informations sur l'utilisateur et le répertoire personnel
  home.username = "crazypi";
  home.homeDirectory = "/home/crazypi";

  # État de la version de Home Manager (à ne pas changer après l'installation)
  home.stateVersion = "25.11"; 

  # Paquets spécifiques à l'utilisateur (déplace-les ici depuis configuration.nix)
  home.packages = with pkgs; [
    firefox
    
    # Ajoute tes logiciels ici
    #
    
 ## cli
    helix
    inxi
    fastfetch
    btop
    htop
    #stacer????    


    ## gui
    vivaldi
    libreoffice-fresh
    onlyoffice-desktopeditors
    vscodium  
    jetbrains.clion
    inkscape-with-extensions
    zoom-us
        #audacity
    
    
    #pour la programation rust 
    rustc          # Le compilateur
    cargo          # Le gestionnaire de paquets et de build
    rust-analyzer  # INDISPENSABLE pour l'auto-complétion dans VSCodium/Helix
    rustfmt        # Pour formater ton code automatiquement
    clippy         # Le linter qui te donne des conseils de pro 
    #rustup
    
    # LE COMPILATEUR C (pour le linker)
    gcc
    audacity


    #gnome-tweaks
    #gnome extention
    #gnomeExtensions.dash-to-dock
    #gnomeExtensions.appindicator
    #gnomeExtensions.system-monitor
    #gnomeExtensions.quick-lofi

        #

   



    ###################################
    #### unstable     #################
    ###################################


    # Gimp avec plugins depuis la branche UNSTABLE
    unstable-pkgs.gimp-with-plugins
    #audacity
    #unstable-pkgs.audacity
    
  ]
  
  ++ (if isGnome then [
    gnome-tweaks
    gnomeExtensions.dash-to-dock
    gnomeExtensions.appindicator
    gnomeExtensions.system-monitor
    gnomeExtensions.quick-lofi
    gnomeExtensions.blur-my-shell
  ] else []);


  # --- Tes réglages Dash to Dock récupérés ---
  dconf.settings =  lib.mkIf isGnome {
    "org/gnome/shell/extensions/dash-to-dock" = {
      background-opacity = 0.06;
      custom-theme-shrink = true;
      dash-max-icon-size = 31;
      dock-position = "BOTTOM";
      height-fraction = 0.90;
      preferred-monitor = -2;
      preferred-monitor-by-connector = "eDP-1";
      transparency-mode = "FIXED";

    };
    "org/gnome/desktop/interface" = {
    middle-click-paste = true;
    };
  };

  

  # Gestion des fichiers de configuration (Dotfiles)
  home.file = {
    # Exemple : créer un fichier .bash_aliases
    # ".bash_aliases".text = "alias ll='ls -la'";
  };

  # Configuration de programmes spécifiques via HM
  programs.bash = {
    enable = true;
    shellAliases = {
      ll = "ls -la";
      updateuefi = "sudo nixos-rebuild switch --flake /home/crazypi/dotfiles#pc-uefi";
      updatevmuefi = "sudo nixos-rebuild switch --flake /home/crazypi/dotfiles#vm-uefi";      
      updatebios = "sudo nixos-rebuild switch --flake /home/crazypi/dotfiles#vm-bios";
      upgradeuefi = "cd ~/dotfiles && nix flake update && updateuefi";
      upgradevmuefi = "cd ~/dotfiles && nix flake update && updatevmuefi";
      upgradebios = "cd ~/dotfiles && nix flake update && updatebios";
      clean = "sudo nix-collect-garbage -d && nix-collect-garbage -d";
    };
  };
  
  
  # Laisse Home Manager gérer lui-même
  programs.home-manager.enable = true;
}

