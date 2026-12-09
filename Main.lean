import VersoManual
import Tfm
import Config

/-!
# `lake exe tfm`

The entry point for generating the book. Output locations come from `Config` and cannot be
overridden from the command line.
-/

open Verso.Genre.Manual

def usage : String :=
  "Usage: lake exe tfm <web | pdf>

  web   Generate the website.
  pdf   Generate the PDF."

/-- Prints a line and flushes, so it shows up immediately even when output is redirected. -/
def say (msg : String) : IO Unit := do
  let out ← IO.getStdout
  out.putStrLn msg
  out.flush

/--
Publishes `key=value` as a step output when running under GitHub Actions, which sets
`GITHUB_OUTPUT` to a file collecting them. Does nothing elsewhere.
-/
def githubOutput (key value : String) : IO Unit := do
  let some file ← IO.getEnv "GITHUB_OUTPUT" | return
  IO.FS.withFile file .append fun h => h.putStrLn s!"{key}={value}"

def web : IO UInt32 := do
  let code ← manualMain (%doc Tfm) (options := []) (config := Config.web)
  if code != 0 then return code
  say s!"Website written to {Config.webDir}"
  githubOutput Config.webOutputKey Config.webDir.toString
  return 0

-- TODO: compile `Config.texDir / "main.tex"` into `Config.pdfFile` (lualatex, or pandoc + Typst).
def pdf : IO UInt32 := do
  let code ← manualMain (%doc Tfm) (options := []) (config := Config.tex)
  if code != 0 then return code
  IO.eprintln s!"PDF generation is not implemented yet. TeX sources written to {Config.texDir}"
  return 1

def main : List String → IO UInt32
  | ["web"] => web
  | ["pdf"] => pdf
  | ["--help"] | ["-h"] => do say usage; return 0
  | _ => do IO.eprintln usage; return 1
