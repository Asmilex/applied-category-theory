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

def sourceDate : IO (Option String) := do
  let out ← IO.Process.output { cmd := "git", args := #["log", "-1", "--format=%ct", "--", "*.lean"] }
  let date := out.stdout.trimAscii.toString
  return if out.exitCode == 0 && !date.isEmpty then some date else none

def latexmk : IO UInt32 := do
  let date ← sourceDate
  -- The trailing separator keeps TeX's default search path after ours.
  let support := (← IO.currentDir) / Config.texSupportDir
  let env := #[("TEXINPUTS", some s!"{support}{System.SearchPath.separator}")] ++
    match date with
    | some d => #[("SOURCE_DATE_EPOCH", some d), ("FORCE_SOURCE_DATE", some "1"), ("TZ", some "UTC")]
    | none => #[]
  let child ← IO.Process.spawn {
    cmd := "latexmk"
    args := #["-lualatex", "-interaction=nonstopmode", "-halt-on-error", "-file-line-error",
      "main.tex"]
    cwd := Config.texDir
    env
  }
  child.wait

def pdf : IO UInt32 := do
  let code ← manualMain (%doc Tfm) (options := []) (config := Config.tex)
  if code != 0 then return code
  let code ← try latexmk catch e =>
    IO.eprintln s!"Could not run latexmk: {e}. Is TeX Live installed (`nix develop`)?"
    return 1
  if code != 0 then
    IO.eprintln s!"latexmk failed. See {Config.texDir / "main.log"}"
    return code
  IO.FS.writeBinFile Config.pdfFile (← IO.FS.readBinFile (Config.texDir / "main.pdf"))
  say s!"PDF written to {Config.pdfFile}"
  githubOutput Config.pdfOutputKey Config.pdfFile.toString
  return 0

def main : List String → IO UInt32
  | ["web"] => web
  | ["pdf"] => pdf
  | ["--help"] | ["-h"] => do say usage; return 0
  | _ => do IO.eprintln usage; return 1
