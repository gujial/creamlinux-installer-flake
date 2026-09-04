{
  description = "CreamLinux installer packaged as a Nix flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    creamlinux-src = {
      url = "github:Novattz/creamlinux-installer/main";
      flake = false;
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      creamlinux-src,
      ...
    }:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
      pkgsFor = system: import nixpkgs { inherit system; };
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = pkgsFor system;
          creamlinux-installer = pkgs.callPackage "${creamlinux-src}/package.nix" { };
        in
        {
          inherit creamlinux-installer;
          default = creamlinux-installer;
        }
      );

      apps = forAllSystems (
        system:
        let
          package = self.packages.${system}.default;
        in
        {
          creamlinux-installer = {
            type = "app";
            program = "${package}/bin/creamlinux";
            meta.description = "DLC manager for Steam games on Linux";
          };
          default = self.apps.${system}.creamlinux-installer;
        }
      );

      devShells = forAllSystems (
        system:
        let
          pkgs = pkgsFor system;
        in
        {
          default = pkgs.mkShell {
            inputsFrom = [ self.packages.${system}.default ];
          };
        }
      );

      formatter = forAllSystems (system: (pkgsFor system).nixfmt-tree);
    };
}
