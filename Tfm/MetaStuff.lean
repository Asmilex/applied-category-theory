import VersoManual

open Verso.Genre Manual
open Verso.Genre.Manual.InlineLean

set_option pp.rawOnError true

#doc (Manual) "Meta stuff" =>

[This work is built in public](https://notes.andymatuschak.org/zCMhncA1iSE74MKKYQS5PBZ). The following section contains messy todo lists and scattered thoughts that might cross my mind. In one way or another they will reflect the current vision of the project, my priorities and —purposefully— its limitations.

TODO:

- add Iker and Michel to the list of authors/codirectos (is there a particular field for that?)
- styling
  - typography
    - aesthetics: usual clean look, like in asmilex.casa?
    - monospace: iosevka? julia mono.
      - keep in mind it needs to play nice with mathematics; e.g. ∀ ∃
    - body: inter or variations? e.geist
  - color
    - let's go again with monochrome + one shade? e.g. red like in asmilex.casa/raytracing?
    - duotone?
    - look for inspirations
- pdf generation
  - point to the pdf in the main section.
  - ci builds pdf too.
  - can compile using typst? -> lean |> tex |> pandoc + ilm' -> pdf?
  - if not, just use tex and backport features?
- point to repo+pdf on main page.
- ai disclosure.
- bib
  - pick up stuff from my obsidian note, bring them here.
  - leave todos to myself so that i can get started on reading during christmas.
- components
  - theorems, propositions, definitions, etc.
  - meta comments? automatically gathering them on meta, with links to them? worked wonderfully well with other works (never used those sections though?)
  - i think verso already had some of those? landing page shows some of them.
  - need to translate to both pdf and web.
- agents.md
  - editor notes, let me think, yada yada. see mimec agents.md
  - oh, i will have to learn what patterns the llm exhibits on this thing, first time seeing how it tackles lean.
- move out of the readme stuff that i'm writing here.
- dev builds
  - instructions for dev builds.
- diagrams?
  - expensive in terms of size for the pdf BUT on web, oh i'm all up for them.
  - maybe animations too?
