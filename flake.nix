{
  description = "Environment for Lean's Verso book.";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};

        # The LaTeX packages used by the preamble Verso emits, mirroring the
        # list Verso's own CI installs to build its PDFs.
        texlive = pkgs.texliveBasic.withPackages (ps: with ps; [
          latexmk
          l3packages tools xpatch booktabs footmisc environ hyperref
          titlesec tocloft enumitem fmtcount glossaries datatool caption
          babel fontspec textcase memoir
          sourcecodepro sourcesanspro sourceserifpro
          fvextra upquote lineno float tcolorbox tikzfill pdfcol listings
          epstopdf-pkg pgf etoolbox ulem newunicodechar svg transparent
          trimspaces xkeyval catchfile
          dejavu  # Verso uses DejaVu Sans Mono as a fallback for Unicode in code
        ]);
      in {
        # elan installs the Lean version pinned in lean-toolchain.
        # Verso and Mathlib require an exact version, so we don't use
        # the lean4 package from nixpkgs.
        devShells.default = pkgs.mkShellNoCC {
          packages = [ pkgs.elan texlive ];
          # Darwin's stdenv targets macOS 14, but the Lean toolchain
          # ships libraries built for 15 and the linker warns on every
          # build.
          shellHook = "unset MACOSX_DEPLOYMENT_TARGET";
        };
      });
}
