import VersoManual

/-!
# Build configuration

The single source of truth for where the book is generated and how Verso renders it.
`lake exe tfm`, `lake exe dev` and CI all read from here; nothing else should spell out a path.
-/

open Verso.Genre.Manual

namespace Config

/-- Root of every generated artifact. -/
def outDir : System.FilePath := "_out"

/-- The website. Verso names the multi-page HTML directory `html-multi` inside its destination. -/
def webDir : System.FilePath := outDir / "html-multi"

/-- The TeX sources. Verso writes them to `tex/main.tex` inside its destination. -/
def texDir : System.FilePath := outDir / "tex"

/-- The final PDF. -/
def pdfFile : System.FilePath := outDir / "tfm.pdf"

/--
Name of the GitHub Actions step output that holds `webDir`.
CI reads it as `steps.<id>.outputs.tfm-web-output`.
-/
def webOutputKey : String := "tfm-web-output"

/-- Settings shared by every output format. -/
def render : RenderConfig where
  destination := outDir
  emitTeX := false
  emitHtmlSingle := .no
  emitHtmlMulti := .no
  htmlDepth := 2
  sourceLink := some "https://github.com/Asmilex/applied-category-theory"
  issueLink := some "https://github.com/Asmilex/applied-category-theory/issues"

/-- Settings for `lake exe tfm web`. -/
def web : RenderConfig := { render with emitHtmlMulti := .immediately }

/-- Settings for `lake exe tfm pdf`. -/
def tex : RenderConfig := { render with emitTeX := true }

end Config
