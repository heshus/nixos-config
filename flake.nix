
{
  description = "linux-porno";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    firefox-addons = {
      url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    spicetify-nix = {
        url = "github:Gerg-L/spicetify-nix";
        inputs.nixpkgs.follows = "nixpkgs";
    };
    serein = {
        url = "github:ViceVerse-cz/Serein";
        inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim.url = "github:nix-community/nixvim";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };



  };

  outputs = { nixpkgs, ... } @ inputs:

  let
    username = "heshus";

    mkHost = {
      hostDir,
      gpuModule,
      extraModules ? [],
    }:
      nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        specialArgs = {
          inherit inputs username;
        };

        modules = [
          ./modules/common.nix
          gpuModule
          ./hosts/${hostDir}/configuration.nix

          inputs.home-manager.nixosModules.home-manager

          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = "backup";

              sharedModules = [
                inputs.nixvim.homeModules.nixvim
              ];

              extraSpecialArgs = {
                inherit inputs username;
              };

              users.${username} = import ./home/home.nix;
            };
          }
        ] ++ extraModules;
      };

  in {
    nixosConfigurations = {
      nixos-laptop = mkHost {
        hostDir = "laptop";
        gpuModule = ./modules/gpu-amd.nix;
      };

      nixos-desktop = mkHost {
        hostDir = "desktop";
        gpuModule = ./modules/gpu-nvidia.nix;

        extraModules = [
        ];
      };
    };
  };
}
