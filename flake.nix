{
  description = "Environment for Lean's Verso book.";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in {
        # elan installs the Lean version pinned in lean-toolchain.
        # Verso and Mathlib require an exact version, so we don't use
        # the lean4 package from nixpkgs.
        devShells.default = pkgs.mkShellNoCC {
          packages = [ pkgs.elan ];
          # Darwin's stdenv targets macOS 14, but the Lean toolchain
          # ships libraries built for 15 and the linker warns on every
          # build.
          shellHook = "unset MACOSX_DEPLOYMENT_TARGET";
        };
      });
}
