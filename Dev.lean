import VersoServe
import Config
import Lean.Data.Json

/-!
# Development server

`lake exe dev` builds the book, serves it over HTTP and rebuilds it whenever a `.lean` file changes.
Served pages carry a small script that reloads the browser after each successful build and shows
the errors when it fails. The script is only injected while serving: it never ends up in the generated
files nor on the published site.

Static files are served by `VersoServe`, the library behind Verso's `verso-serve` server.
-/

open Std Async Http
open VersoServe

namespace Dev

/-! ## Options -/

structure Options where
  host : String := "127.0.0.1"
  port : Nat := 8000

def usage : String :=
  "Usage: lake exe dev [--host ADDRESS] [--port PORT]

  --host ADDRESS  Interface to listen on (default: 127.0.0.1).
                  With 0.0.0.0 the site is reachable from other devices on the network.
  --port PORT     Port (default: 8000; if it is taken, the next free one is used)."

def parseArgs : List String → Options → Except String Options
  | [], o => .ok o
  | "--host" :: h :: rest, o => parseArgs rest { o with host := h }
  | "--port" :: p :: rest, o =>
    match p.toNat? with
    | some n => parseArgs rest { o with port := n }
    | none => .error s!"Invalid port: {p}"
  | a :: _, _ => .error s!"Unknown option: {a}"

/-! ## Build status -/

/-- The state the browser polls at `/__dev/status`. -/
structure Status where
  /-- Number of successful builds. The browser reloads when it changes. -/
  version : Nat := 0
  building : Bool := false
  /-- The output of the last build, if it failed. -/
  error : Option String := none

def Status.toJson (s : Status) : String :=
  Lean.Json.compress <| Lean.Json.mkObj [
    ("version", s.version),
    ("building", s.building),
    ("error", Lean.toJson s.error)
  ]

/-! ## Building -/

/-- Runs a command. Returns its output if it fails. -/
def run (cmd : String) (args : Array String) : IO (Option String) := do
  let out ← IO.Process.output { cmd, args }
  if out.exitCode == 0 then return none
  -- Lake's `trace:` lines are the full compiler invocation: noise when reading the error.
  let lines := (out.stdout ++ out.stderr).splitOn "\n" |>.filter (!·.startsWith "trace:")
  return some ("\n".intercalate lines).trimAscii.toString

/-- Prints a line and flushes, so it shows up immediately even when output is redirected. -/
def say (msg : String) : IO Unit := do
  let out ← IO.getStdout
  out.putStrLn msg
  out.flush

/-- Milliseconds as seconds with one decimal: `2934` → `"2.9 s"`. -/
def showSecs (ms : Nat) : String :=
  s!"{ms / 1000}.{(ms % 1000) / 100} s"

def build (status : IO.Ref Status) : IO Unit := do
  let lake := (← IO.getEnv "LAKE").getD "lake"
  status.modify ({ · with building := true })
  say "Building…"
  let start ← IO.monoMsNow
  -- `lake exe` rebuilds whatever changed before running.
  let result ← run lake #["exe", "tfm", "web"]
  let secs := showSecs ((← IO.monoMsNow) - start)
  match result with
  | none =>
    status.modify fun s => { s with version := s.version + 1, building := false, error := none }
    say s!"✔ Done in {secs}"
  | some err =>
    status.modify fun s => { s with building := false, error := some err }
    say s!"✖ Build failed ({secs}):\n{err}"

/-! ## File watching -/

/-- The book's sources and their modification times. -/
abbrev Snapshot := Array (String × IO.FS.SystemTime)

def snapshot : IO Snapshot := do
  let tfm ← if ← System.FilePath.isDir "Tfm" then System.FilePath.walkDir "Tfm" else pure #[]
  let roots := #["Tfm.lean", "Main.lean", "Config.lean", "lakefile.toml"].map System.FilePath.mk
  let files := roots ++ tfm.filter (·.extension == some "lean")
  let mut snap := #[]
  for f in files do
    -- A file may vanish between listing and reading it (for instance, while an editor saves it).
    try
      let md ← f.metadata
      snap := snap.push (f.toString, md.modified)
    catch _ => pure ()
  return snap.qsort (·.1 < ·.1)

/-- Checks for changes every 300 ms and rebuilds when there are any. -/
partial def watch (status : IO.Ref Status) (prev : Snapshot) : IO Unit := do
  IO.sleep 300
  let now ← snapshot
  if now == prev then return ← watch status prev
  -- Some editors save in several steps; wait for them to finish.
  IO.sleep 150
  let now ← snapshot
  build status
  watch status now

/-! ## Server -/

/-- Reloads the page after each successful build and shows the error when one fails. -/
def reloadScript : String := "<script>
(() => {
  let seen = null;
  const box = document.createElement('pre');
  box.style.cssText = 'position:fixed;left:1em;right:1em;bottom:1em;max-height:50vh;overflow:auto;margin:0;padding:1em;background:#2b1111;color:#ffd7d7;font-size:13px;line-height:1.4;border-radius:6px;white-space:pre-wrap;z-index:99999;display:none';
  const badge = document.createElement('div');
  badge.textContent = 'Building…';
  badge.style.cssText = 'position:fixed;top:1em;right:1em;padding:.3em .7em;background:#333;color:#fff;font:13px sans-serif;border-radius:4px;z-index:99999;display:none';
  document.addEventListener('DOMContentLoaded', () => document.body.append(box, badge));
  const tick = async () => {
    try {
      const s = await (await fetch('/__dev/status', { cache: 'no-store' })).json();
      if (seen !== null && s.version !== seen) { location.reload(); return; }
      seen = s.version;
      badge.style.display = s.building ? 'block' : 'none';
      box.textContent = s.error ?? '';
      box.style.display = s.error ? 'block' : 'none';
    } catch {}
    setTimeout(tick, 500);
  };
  tick();
})();
</script>"

def inject (html : String) : String :=
  match html.splitOn "</body>" with
  | [_] => html ++ reloadScript
  | parts =>
    -- Insert the script before the last `</body>`.
    "</body>".intercalate parts.dropLast ++ reloadScript ++ "</body>" ++ parts.getLast!

/-- The HTML page a request maps to, if any. -/
def htmlPage (segs : Array String) (trailingSlash : Bool) : IO (Option System.FilePath) := do
  let some safe := confineSegments segs | return none
  let path := safe.foldl (· / ·) Config.webDir
  if ← path.isDir then
    -- Without the trailing slash, VersoServe redirects and the request comes back with it.
    let index := path / "index.html"
    return if trailingSlash && (← index.pathExists) then some index else none
  return if path.extension == some "html" && (← path.pathExists) then some path else none

def handle (config : ServeConfig) (mounts : Array ResolvedMount) (status : IO.Ref Status)
    (req : Request Body.Stream) : Async (Response Body.Any) := do
  let segs := req.line.uri.path.normalize.toDecodedSegments
  let fsSegs := segs.filter (· != "")
  let noStore := #[("Cache-Control", "no-store")]
  if fsSegs == #["__dev", "status"] then
    let s ← status.get
    return ← respondBytes .ok (noStore.push ("Content-Type", "application/json")) s.toJson.toUTF8
  if let some page ← htmlPage fsSegs (fsSegs.isEmpty || segs.back? == some "") then
    let html ← IO.FS.readFile page
    return ← respondBytes .ok (noStore.push ("Content-Type", "text/html; charset=utf-8"))
      (inject html).toUTF8
  handleRequest config mounts req

def main (args : List String) : IO UInt32 := do
  let opts ← match parseArgs args {} with
    | .ok o => pure o
    | .error e => IO.eprintln s!"{e}\n\n{usage}"; return 1
  let some ip := Net.IPv4Addr.ofString opts.host
    | IO.eprintln s!"Invalid IPv4 address: {opts.host}"; return 1
  let some port := Port.ofNat? opts.port
    | IO.eprintln s!"Invalid port: {opts.port}"; return 1

  IO.FS.createDirAll Config.webDir
  let config : ServeConfig :=
    { port, quiet := true, mounts := #[{ urlPrefix := "/", dir := Config.webDir }] }
  let mounts ← resolveMounts config.mounts
  let status ← IO.mkRef ({} : Status)
  let handler := Server.Handler.ofFn fun req => do return ← handle config mounts status req
  let httpConfig : Http.Config := { serverName := some (Header.Value.ofString! "tfm-dev") }

  -- The server keeps running in the background while the main thread watches the files.
  let bind := fun (p : UInt16) => do
    try return some (← Server.serve (.v4 (.mk ip p)) handler httpConfig)
    catch _ => return none
  let some (p, _server) ← Async.block (firstAvailable bind port.toUInt16)
    | IO.eprintln s!"No free port found from {opts.port} onwards"; return 1

  let shown := if opts.host == "0.0.0.0" then "localhost" else opts.host
  say s!"Development server at http://{shown}:{p}/ (Ctrl+C to quit)"
  if opts.host == "0.0.0.0" then
    say "  Listening on all interfaces: reachable from the local network."

  let snap ← snapshot
  build status
  watch status snap
  return 0

end Dev

def main (args : List String) : IO UInt32 := Dev.main args
