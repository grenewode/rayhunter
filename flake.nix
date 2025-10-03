{
  description = "Game of Gears";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";

    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      rust-overlay,
      flake-utils,
      ...
    }:
    (flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system}.pkgsCross.armv7l-hf-multiplatform;
        rust-bin = rust-overlay.lib.mkRustBin { } pkgs.buildPackages;

        shell-definition =
          {
            mkShell,
            taplo,
            nixd,
            rust-cbindgen,
            nodePackages,
            android-tools,
            minicom,
          }:
          mkShell {
            packages = [
                (rust-bin.stable.latest.default.override {
                  extensions = ["rust-src" "rust-analyzer" "rustfmt"];
                  targets = [ "armv7-unknown-linux-musleabihf" ];
                })
                taplo
              nixd
              rust-cbindgen
              nodePackages.npm
              android-tools
              minicom
            ];
          };
      in
      {
        formatter = pkgs.nixfmt-rfc-style;

        devShells.default = pkgs.callPackage shell-definition { };
      }
    ));
}
