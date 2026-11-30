# kde.nix - Configuration du Desktop Environment KDE Plasma
{ config, pkgs, ... }:

{
  # --- Activation de KDE Plasma ---
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # --- Clavier (spécifique X11/KDE) ---
  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };

  # --- Paquets KDE / intégration ---
  environment.systemPackages = with pkgs; [
    kdePackages.dolphin          # Gestionnaire de fichiers
    kdePackages.konsole          # Terminal
    kdePackages.ark              # Archive manager
    kdePackages.kate             # Éditeur de texte
    kdePackages.gwenview         # Visionneuse d'images
    kdePackages.okular           # Lecteur PDF
    kdePackages.spectacle        # Capture d'écran
  ];

  # --- Suppression des paquets KDE par défaut non désirés (optionnel) ---
  # environment.plasma6.excludePackages = with pkgs.kdePackages; [
  #   elisa          # Lecteur musique
  #   khelpcenter
  #   krdc
  # ];
}