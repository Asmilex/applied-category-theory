import VersoManual
open Verso.Genre.Manual

namespace Config

/-- Root of every generated artifact. -/
def outDir : System.FilePath := "_out"

/-- The website. Verso names the multi-page HTML directory `html-multi` inside its destination. -/
def webDir : System.FilePath := outDir / "html-multi"

/-- The TeX sources. Verso writes them to `tex/main.tex` inside its destination. -/
def texDir : System.FilePath := outDir / "tex"

/--
TeX support files that are checked in, such as `luaotfload-blacklist.cnf`. `lake exe tfm pdf`
adds it to `TEXINPUTS`.
-/
def texSupportDir : System.FilePath := "tex"

/--
The final PDF. Unlike everything else it lives outside `outDir`: it is committed to the repository
so that it can be linked from the book. `Tfm.Frontpage.pdfUrl` points to it on GitHub: keep it in
sync if this moves.
-/
def pdfFile : System.FilePath := "tfm.pdf"

/--
Name of the GitHub Actions step output that holds `webDir`.
CI reads it as `steps.<id>.outputs.tfm-web-output`.
-/
def webOutputKey : String := "tfm-web-output"

/-- Name of the GitHub Actions step output that holds `pdfFile`. -/
def pdfOutputKey : String := "tfm-pdf-output"

/-- Settings shared by every output format. -/
def render : RenderConfig where
  destination := outDir
  emitTeX := false
  emitHtmlSingle := .no
  emitHtmlMulti := .no
  htmlDepth := 2
  sourceLink := some "https://github.com/Asmilex/applied-category-theory"
  issueLink := some "https://github.com/Asmilex/applied-category-theory/issues"

def web : RenderConfig := { render with emitHtmlMulti := .immediately }
def tex : RenderConfig := { render with emitTeX := true }

end Config
