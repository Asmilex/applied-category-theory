{
  description = "Environment for Lean's Verso book.";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in {
        # elan instala la versión de Lean fijada en lean-toolchain.
        # Verso y Mathlib exigen una versión exacta, así que no usamos
        # el lean4 de nixpkgs.
        devShells.default = pkgs.mkShellNoCC {
          packages = [ pkgs.elan ];
          # El stdenv de Darwin fija macOS 14 como objetivo, pero el
          # toolchain de Lean trae bibliotecas compiladas para 15 y el
          # enlazador avisa en cada build.
          shellHook = "unset MACOSX_DEPLOYMENT_TARGET";
        };
      });
}
