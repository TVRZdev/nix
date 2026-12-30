{
  description = "NixOS configurations for keyaki and sugi";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-flatpak.url = "github:gmodena/nix-flatpak/v0.8.0";
    bootvine = {
      url = "git+https://codeberg.org/wvhulle/bootvine";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    freesm = {
      url = "github:freesmteam/freesmlauncher";
    };
    freshgram = {
      url = "github:ArisoN-ext/freshGram-nix";
    };
    nixcord = {
      url = "github:4evy/nixcord";
      inputs.nixpkgs-packages.follows = "nixpkgs";
    };
    spicetify = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        home-manager.follows = "home-manager";
        nixpkgs.follows = "nixpkgs";
      };
    };
  };

  outputs = inputs @ {
    nixpkgs,
    ...
  }: let
    hostSystems = {
      keyaki = "x86_64-linux";
      sugi = "x86_64-linux";
    };
    supportedSystems = nixpkgs.lib.unique (builtins.attrValues hostSystems);
    forAllSystems = nixpkgs.lib.genAttrs supportedSystems;

    unstableOverlay = final: _prev: {
      unstable = import nixpkgs {
        system = final.stdenv.hostPlatform.system;
        config.allowUnfree = true;
      };
    };
    localPackagesOverlay = final: _prev: {
      localPackages = import ./packages {pkgs = final;};
    };

    commonModules = [
      inputs.disko.nixosModules.disko
      ./modules/common.nix
      {nixpkgs.overlays = [unstableOverlay localPackagesOverlay];}
    ];

    mkNixosSystem = {
      modules,
      nixpkgsSource ? nixpkgs,
      specialArgs ? {},
      system,
    }:
      nixpkgsSource.lib.nixosSystem {
        inherit specialArgs system;
        modules = commonModules ++ modules;
      };
  in {
    nixosConfigurations = {
      keyaki = mkNixosSystem {
        nixpkgsSource = nixpkgs;
        system = hostSystems.keyaki;
        specialArgs = {
          inputs = inputs // {nixpkgs = nixpkgs;};
        };
        modules = [
          inputs.home-manager.nixosModules.home-manager
          inputs.nix-flatpak.nixosModules.nix-flatpak
          inputs.bootvine.nixosModules.default
          ./hosts/keyaki
          {
            home-manager = {
              sharedModules = [
                inputs.zen-browser.homeModules.beta
                inputs.spicetify.homeManagerModules.spicetify
                inputs.nixcord.homeModules.nixcord
              ];
              extraSpecialArgs = {
                inherit (inputs) freesm freshgram spicetify;
              };
            };
          }
        ];
      };

      sugi = mkNixosSystem {
        nixpkgsSource = nixpkgs;
        system = hostSystems.sugi;
        specialArgs = {
          inputs = inputs // {nixpkgs = nixpkgs;};
        };
        modules = [./hosts/sugi];
      };
    };

    formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.alejandra);
  };
}
