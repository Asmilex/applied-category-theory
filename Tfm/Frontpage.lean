import VersoManual


open Verso Doc Elab
open Verso.Genre Manual
open Verso.Output

namespace Tfm.Frontpage

/-! ## Data -/


def titulo : String := "Applied Category Theory"
def author : String := "Andrés Millán Muñoz"
def codirectores : String := ", ".intercalate  ["Iker de las Heras", "Miguel A. Marco-Buzunariz"]
def master : String := "Master's Degree in Modeling and Research in Mathematics, Statistics and Computing"
def university : String := "University of Zaragoza"
def tipo : String := "Masters's thesis"
def curso : String := "2026/2027"

/-- The repository holding the sources and the committed PDF. -/
def repo : String := "https://github.com/Asmilex/applied-category-theory"

/-- The PDF, as committed by CI at `Config.pdfFile`. Keep the file name in sync with it. -/
def pdfUrl : String := s!"{repo}/blob/main/tfm.pdf"

/-- The line describing the degree. -/
def institucion : String := s!"{tipo}. {master}. {university}, curso {curso}."

/-! ## Rendering -/

/-- Escapes a plain string for TeX. -/
def tex (s : String) : String := (TeX.text s).asString

/-- The TeX title page: a redefinition of `\maketitle` with plain text lines. -/
def texPreamble : String :=
  s!"\\renewcommand\{\\maketitle}\{%
  \\begin\{center}
    \{\\LARGE {tex titulo}}

    \\bigskip
    Autor: {tex author}

    Codirigido por: {tex codirectores}

    \\bigskip
    {tex institucion}
  \\end\{center}%
}"

/-- Hides Verso's default author list, since the title page block already shows the author. -/
def css : String := ".titlepage > .authors { display: none; }"

block_extension Block.frontpage where
  traverse _ _ _ := pure none
  toTeX := some fun _ _ _ _ _ => pure .empty
  toHtml :=
    open Verso.Output.Html in
    some fun _ _ _ _ _ => pure {{
      <p>"Author: "{{author}}</p>
      <p>"Co-directed by: "{{codirectores}}</p>
      <p>{{institucion}}</p>
      <p><a href={{pdfUrl}}>"PDF"</a>" · "<a href={{repo}}>"Source code"</a></p>
    }}
  extraCss := [css]
  preamble := [texPreamble]

/-- Renders the title page: author, supervisors and institution. -/
@[block_command]
meta def frontpage : BlockCommandOf Unit
  | () => ``(Block.other Block.frontpage #[])

end Tfm.Frontpage
