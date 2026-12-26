{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    nixvim.url = "github:nix-community/nixvim/nixos-26.11";
    # nixvim.inputs.nixpkgs.follows = "nixpkgs";
    stylix.url = "github:nix-community/stylix/release-26.11";
    stylix.inputs.nixpkgs.follows = "nixpkgs";
    # dw-proton.url = "github:imaviso/dwproton-flake";
    nix-index-database.url = "github:nix-community/nix-index-database";
    nix-index-database.inputs.nixpkgs.follows = "nixpkgs";
    cava-bg.url = "github:timasoft/cava-bg";
    cava-bg.inputs.nixpkgs.follows = "nixpkgs";
    # The repo has no flake.nix, so it is a source input.
    rustingstrata.url = "github:RustingStudio/RustingStrata";
    rustingstrata.flake = false;
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      nixvim,
      stylix,
      # dw-proton,
      nix-index-database,
      cava-bg,
      rustingstrata,
      ...
    }:
    let
      system = "x86_64-linux";
      pipx-fix-overlay = final: prev: {
        pipx = prev.pipx.overridePythonAttrs (old: {
          doCheck = false;
        });
      };
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
        config.permittedInsecurePackages = [ "pnpm-10.29.2" ];
        overlays = [ pipx-fix-overlay ];
      };
      unstablePkgs = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
        config.cudaSupport = true;
        config.cudaCapabilities = [ "8.9" ];
        config.permittedInsecurePackages = [ "pnpm-10.29.2" ];
        overlays = [ pipx-fix-overlay ];
      };
      rustingstrataPkg = unstablePkgs.callPackage ./pkgs/rustingstrata.nix {
        rustingstrataSrc = rustingstrata;
        cudaPkg = unstablePkgs.cudaPackages;
      };
    in
    {
      packages."${system}" = {
        rustingstrata = rustingstrataPkg;
      };

      nixosConfigurations.timabook = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          ./configuration.nix
          nix-index-database.nixosModules.default
          { programs.nix-index-database.comma.enable = true; }
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
          }
          # {
          #   programs.steam.extraCompatPackages = [
          #     dw-proton.packages.${pkgs.stdenv.hostPlatform.system}.dw-proton
          #   ];
          # }
        ];
        specialArgs = {
          inherit rustingstrataPkg;
          unstable = unstablePkgs;
          stable = pkgs;
        };
      };

      homeConfigurations.tima = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = {
          inherit nixvim;
          unstable = unstablePkgs;
        };
        modules = [
          nixvim.homeModules.nixvim
          stylix.homeModules.stylix
          cava-bg.homeManagerModules.cava-bg
          ./home.nix
        ];
      };
    };
}
