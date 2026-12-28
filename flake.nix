{
  description = "System configuration for raspi-doboz server";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware/master";
      inputs.nixpkgs.follows = "null";
    };
    nixos-raspberrypi = {
      url = "github:nvmd/nixos-raspberrypi/main";
      # a long running build is cached with their nixpkgs, let's keep it for now
      #inputs.nixpkgs.follows = "nixpkgs";
      inputs.argononed.follows = "null";
      inputs.nixos-images.follows = "null";
      inputs.flake-compat.follows = "null";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "null";
    };
    moe = {
      url = "github:tchfoo/moe";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    ymstnt-website = {
      url = "git+https://git.tchfoo.com/ymstnt/website";
      flake = false;
    };
    the-missing-hardware-naming-schemes = {
      url = "git+https://git.tchfoo.com/gepbird/the-missing-hardware-naming-schemes";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
    };
    nixpkgs-patcher.url = "github:gepbird/nixpkgs-patcher";
    nixpkgs-patch-nixos-nginx-add-build-time-syntax-validation = {
      url = "https://github.com/NixOS/nixpkgs/pull/474858.diff";
      flake = false;
    };
    nixpkgs-patch-proton-lumo-code-init = {
      url = "https://github.com/NixOS/nixpkgs/pull/600453.diff";
      flake = false;
    };
    nixpkgs-patch-cmake-format-fix-build = {
      url = "https://github.com/NixOS/nixpkgs/pull/607566.diff";
      flake = false;
    };
    nixpkgs-patch-fastmod-base-fix-build = {
      url = "https://github.com/NixOS/nixpkgs/pull/607461.diff";
      flake = false;
    };
    nixpkgs-patch-bottom-0-16-0 = {
      url = "https://github.com/NixOS/nixpkgs/pull/607202.diff";
      flake = false;
    };
    nixpkgs-patch-pocket-id-3-4-0 = {
      url = "https://github.com/NixOS/nixpkgs/pull/606955.diff";
      flake = false;
    };
    nixpkgs-patch-pocket-id-3-5-0 = {
      url = "https://github.com/NixOS/nixpkgs/pull/608237.diff";
      flake = false;
    };
    nixpkgs-patch-vue-language-server3-4-3 = {
      url = "https://github.com/NixOS/nixpkgs/pull/599072.diff";
      flake = false;
    };
    nixpkgs-patch-vue-language-server3-4-4 = {
      url = "https://github.com/NixOS/nixpkgs/pull/607459.diff";
      flake = false;
    };
    tangled-core = {
      url = "git+https://tangled.org/tangled.org/core";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.fenix.follows = "fenix";
      inputs.microvm.follows = "null";
      inputs.indigo.follows = "null";
      inputs.hydrant-dev.follows = "null";
      inputs.hydrant.follows = "null";
      inputs.ibm-plex-mono-src.follows = "null";
      inputs.timeless-fonts-src.follows = "null";
      inputs.gomod2nix.follows = "null";
      inputs.flake-compat.follows = "null";
      inputs.nixpkgs-pds.follows = "null";
      inputs.sqlite-lib-src.follows = "null";
    };
    gep-dotfiles = {
      url = "git+https://git.tchfoo.com/gepbird/dotfiles";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.sops-nix.follows = "null";
      inputs.home-manager.follows = "null";
      inputs.systems.follows = "systems";
      inputs.flake-parts.follows = "flake-parts";
      inputs.dwm-gep.follows = "null";
      inputs.nur.follows = "null";
      inputs.treefmt-nix.follows = "null";
      inputs.nixpkgs-patcher.follows = "null";
      inputs.nixpkgs-patch-pipewire-auto-restart.follows = "null";
      inputs.nix-index-database.follows = "nix-index-database";
    };
    ymstnt-dotfiles = {
      url = "git+https://git.tchfoo.com/ymstnt/dotfiles";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.sops-nix.follows = "null";
      inputs.home-manager.follows = "null";
      inputs.nixpkgs-master.follows = "null";
      inputs.nixpkgs-develop.follows = "null";
      inputs.nixpkgs-unstable.follows = "null";
      inputs.nur.follows = "null";
      inputs.nixpkgs-patcher.follows = "null";
      inputs.nix-index-database.follows = "nix-index-database";
      inputs.blip.follows = "null";
      inputs.nixcord.follows = "null";
    };
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "null";
    };
    # see https://github.com/NixOS/nix/issues/7807
    null.url = "github:input-output-hk/empty-flake";
    # dependencies of the above modules
    systems.url = "github:nix-systems/default";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "null";
    };
    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.rust-analyzer-src.follows = "null";
    };
  };

  outputs =
    inputs: with inputs; {
      nixosConfigurations.raspi-doboz = nixpkgs-patcher.lib.nixosSystem {
        modules = [
          ./hosts/raspi-doboz/configuration.nix
        ];
        specialArgs = inputs;
        nixpkgsPatcher.enableTroubleshootingShell = false;
      };
      nixosConfigurations.raspi5-doboz = nixpkgs-patcher.lib.nixosSystem {
        modules = [
          ./hosts/raspi5-doboz/configuration.nix
        ];
        specialArgs = inputs;
        nixpkgsPatcher.enableTroubleshootingShell = false;
      };
      ci = {
        inherit (self.nixosConfigurations.raspi-doboz.pkgs)
          bottom
          comma
          lix
          nh
          nil
          nvim-gep
          pocket-id
          ;
      };
      formatter.aarch64-linux =
        (treefmt-nix.lib.evalModule self.nixosConfigurations.raspi5-doboz.pkgs {
          programs.nixfmt.enable = true;
        }).config.build.wrapper;
    };

  nixConfig = {
    extra-substituters = [
      "https://nix-community.cachix.org"
      "https://nixos-raspberrypi.cachix.org"
    ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "nixos-raspberrypi.cachix.org-1:4iMO9LXa8BqhU+Rpg6LQKiGa2lsNh/j2oiYLNOQ5sPI="
    ];
  };
}
