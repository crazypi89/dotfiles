# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs,unstable-pkgs, ... }:

{
  
  
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Paris";

  # Select internationalisation properties.
  i18n.defaultLocale = "fr_FR.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "fr_FR.UTF-8";
    LC_IDENTIFICATION = "fr_FR.UTF-8";
    LC_MEASUREMENT = "fr_FR.UTF-8";
    LC_MONETARY = "fr_FR.UTF-8";
    LC_NAME = "fr_FR.UTF-8";
    LC_NUMERIC = "fr_FR.UTF-8";
    LC_PAPER = "fr_FR.UTF-8";
    LC_TELEPHONE = "fr_FR.UTF-8";
    LC_TIME = "fr_FR.UTF-8";
  };

  # Enable the X11 windowing system.
  #services.xserver.enable = true;

  # Enable the GNOME Desktop Environment.
  #services.displayManager.gdm.enable = true;
  #services.desktopManager.gnome.enable = true;

  # Configure keymap in X11
  #services.xserver.xkb = {
  #  layout = "fr";
  #  variant = "";
  #};

  # Configure console keymap
  console.keyMap = "fr";

  # Enable CUPS to print documents.
  services.printing.enable = true;


  #services.desktopManager.gnome.extraGSettingsOverridePackages = [
  #  pkgs.nautilus-open-any-terminal
  #];

  #environment.sessionVariables.NAUTILUS_4_EXTENSION_DIR = "${config.system.path}/lib/nautilus/extensions-4";

  #programs.nautilus-open-any-terminal = {
  #  enable = true;
    # Remplacez par le terminal que vous utilisez (ex: "kgx", "kitty", "alacritty"...)
  #  terminal = "console"; 
  #};

  # enable flatpak
  services.flatpak.enable = true;

  # Activation du dépôt Flathub automatiquement
  system.activationScripts.flatpak-repo = {
    text = ''
      ${pkgs.flatpak}/bin/flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo  || true
    '';
  };
  



  # service avahi pour imprimante
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  
  # activer scanner
#  hardware.sane.enable = true;
#  hardware.sane.extraBackends =  [pkgs.sane-airscan];
   
  
  fonts.packages = with pkgs; [
    corefonts    # Polices Arial, Times New Roman, etc.
    vista-fonts   # Polices Calibri, Cambria
  ];    
      
     
 
  

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.crazypi = {
    isNormalUser = true;
    description = "crazypi";
    extraGroups = [ "networkmanager" "wheel" "scanner" "lp" ];
  };
  users.users.sandra = {
    isNormalUser = true;
    description = "sandra";
    extraGroups = [ "networkmanager" "wheel" "scanner" "lp" ];

   
  };

  # Install firefox.
  programs.firefox.enable = true;


  
  

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
  #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #  wget
  gparted 
  git
  libsecret
  cifs-utils
  # nautilus 
  #nautilus
  #nautilus-python          # Requis pour l'extension
  #nautilus-open-any-terminal
  #gnome-terminal

  ffmpeg          # La base pour presque tous les formats audio/vidéo
  libva-utils     # Pour l'accélération matérielle
  gst_all_1.gst-plugins-ugly # Plugins GStreamer "restricted"
  gst_all_1.gst-plugins-bad
  unzip
  unrar
  p7zip
   

    #drivers
    # 
    canon-cups-ufr2
    gutenprint

  
  ];

   #environment.gnome.excludePackages = with pkgs; [
   # gnome-packagekit # Supprime PackageKit
   # gnome-software
   # epiphany         # Navigateur Web GNOME (Web)
   # geary            # Client Mail
    #gnome-characters # Table des caractères
   # gnome-maps       # Cartes
   # gnome-weather    # Météo
   # gnome-contacts   # Contacts
   # gnome-tour       # Le tutoriel de bienvenue
   # gnome-music      # Musique
   # gnome-photos     # Photos
   # totem            # Vidéos
   # tali             # Jeu
   # iagno            # Jeu
   # hitori           # Jeu
   # atomix           # Jeu
  #];

 
 
  programs.git.enable = true;
  # Dans system.nix
  programs.appimage = {
    enable = true;
    binfmt = true;
  };



  nix.settings.experimental-features = [ "nix-command" "flakes" ];

# Dans system.nix
  nix = {
    settings.auto-optimise-store = true; # Supprime les fichiers en double
    settings.download-buffer-size = 536870912; # 512 Mo en octets (512 * 1024 * 1024)t
        
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 15d";
    };
  };


#point de montage du dossier partagé
fileSystems."/run/user/1000/gvfs/smb-share:server=192.168.122.1,share=share_nixos" = {
  device = "//192.168.122.1/share_nixos";
  fsType = "cifs";
  options = [
    "credentials=/etc/nixos/smb-secrets"
    "uid=1000" # UID de crazypi
    "gid=1000" # GID du groupe de crazypi
    "file_mode=0644"
    "dir_mode=0755"
    "iocharset=utf8"
    "vers=3.0"
    "nofail"
    "x-systemd.automount"
    "x-systemd.idle-timeout=60"
    "x-systemd.device-timeout=5s"
    "x-systemd.mount-timeout=5s"
  ];
};



# Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.autoUpgrade = {
    enable = true;
    allowReboot = true;
    # Indique à NixOS d'utiliser votre configuration locale pc-uefi
    flake = "/home/crazypi/dotfiles#pc-uefi";
    # Met à jour automatiquement les pointeurs du flake.lock pour le système et home-manager
    flags = [
      "--update-input" "nixpkgs"
      "--update-input" "home-manager"
    ];
  };
  
  
  system.stateVersion = "26.05"; # Did you read the comment?  

}
