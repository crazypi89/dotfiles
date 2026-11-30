# gnome.nix - Configuration du Desktop Environment GNOME
{ config, pkgs, ... }:

{
  # --- Activation de GNOME ---
  services.xserver.enable = true;
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # --- Clavier (spécifique X11/GNOME) ---
  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };

  # --- Paquets GNOME / intégration ---
  environment.systemPackages = with pkgs; [
    nautilus
    nautilus-python          # Requis pour l'extension
    nautilus-open-any-terminal
    gnome-terminal
  ];

  # Override GSettings pour nautilus-open-any-terminal
  services.desktopManager.gnome.extraGSettingsOverridePackages = [
    pkgs.nautilus-open-any-terminal
  ];

  environment.sessionVariables.NAUTILUS_4_EXTENSION_DIR =
    "${config.system.path}/lib/nautilus/extensions-4";

  programs.nautilus-open-any-terminal = {
    enable = true;
    terminal = "console";
  };

  # --- Suppression des paquets GNOME par défaut non désirés ---
  environment.gnome.excludePackages = with pkgs; [
    gnome-packagekit
    gnome-software
    epiphany
    geary
    gnome-maps
    gnome-weather
    gnome-contacts
    gnome-tour
    gnome-music
    gnome-photos
    totem
    tali
    iagno
    hitori
    atomix
  ];
}