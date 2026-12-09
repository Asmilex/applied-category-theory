import VersoManual
import Tfm

open Verso.Genre.Manual

def config : RenderConfig where
  emitTeX := false
  emitHtmlSingle := .no
  emitHtmlMulti := .immediately
  htmlDepth := 2
  sourceLink := some "https://github.com/Asmilex/applied-category-theory"
  issueLink := some "https://github.com/Asmilex/applied-category-theory/issues"

def main := manualMain (%doc Tfm) (config := config)
