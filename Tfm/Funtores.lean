import VersoManual

open Verso.Genre Manual
open Verso.Genre.Manual.InlineLean

set_option pp.rawOnError true

#doc (Manual) "Funtores" =>

Un ejemplo mínimo para comprobar que el código Lean se compila y se resalta en la web.

```lean
class Funtor (F : Type → Type) where
  map : (α → β) → F α → F β
  map_id : ∀ (x : F α), map id x = x
  map_comp : ∀ (f : α → β) (g : β → γ) (x : F α),
    map (g ∘ f) x = map g (map f x)

instance : Funtor Option where
  map f
    | none => none
    | some a => some (f a)
  map_id x := by cases x <;> rfl
  map_comp f g x := by cases x <;> rfl
```

La función {lean}`Funtor.map (F := Option)` es la acción del funtor sobre los morfismos.
