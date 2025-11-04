{
  description = "rust develop environment";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    rust-overlay.url = "github:oxalica/rust-overlay";
  };

  outputs = { self, nixpkgs, rust-overlay }:
  let
    system = "x86_64-linux";
    overlays = [ (import rust-overlay) ];
    pkgs = import nixpkgs { inherit system overlays; };

    rustTools = pkgs.rust-bin.stable.latest.default.override {
      extensions = ["rust-src" "rustfmt" "clippy"];
      targets = [
        "x86_64-unknown-linux-gnu"
        "x86_64-pc-windows-gnu"
      ];
    };
  in {
    devShells.${system}.default = pkgs.mkShell {
      buildInputs = with pkgs; [
        rustTools
        pkg-config
        openssl
        pkgsCross.mingwW64.stdenv.cc
        pkgsCross.mingwW64.windows.pthreads
      ];
    };
  };
}
