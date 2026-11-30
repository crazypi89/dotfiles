{
  description = "Ma configuration NixOS Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, ... }@inputs:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      unstable-pkgs = nixpkgs-unstable.legacyPackages.${system};

      # 👇 Change ici pour tester GNOME ou KDE
      # Valeurs possibles : ./gnome.nix  ou  ./kde.nix
       desktopModule = ./gnome.nix;
      #  desktopModule = ./kde.nix;

      # Modules communs à toutes les configs
      commonModules = [
        ./system.nix
        desktopModule
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;


          home-manager.extraSpecialArgs = { 
            inherit unstable-pkgs; 
            isGnome = desktopModule == ./gnome.nix;
          };

          home-manager.users.crazypi = import ./home.nix;
          home-manager.users.sandra  = import ./home-sandra.nix;
        }
      ];
    in
    {
      nixosConfigurations = {
        pc-uefi = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [ ./hosts/pc-uefi/default.nix ] ++ commonModules;
        };

        vm-bios = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [ ./hosts/vm-bios/default.nix ] ++ commonModules;
        };

        vm-uefi = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [ ./hosts/vm-uefi/default.nix ] ++ commonModules;
        };
      };
    };
}