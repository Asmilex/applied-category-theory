import VersoManual
import Tfm.Frontpage
import Tfm.Funtores
import Tfm.MetaStuff

open Verso.Genre Manual
open Verso.Genre.Manual.InlineLean

set_option pp.rawOnError true

#doc (Manual) "Applied Category Theory" =>
%%%
authors := [Tfm.Frontpage.author]
shortTitle := "ACT"
%%%

{Tfm.Frontpage.frontpage}

{include 1 Tfm.Funtores}
{include 1 Tfm.MetaStuff}
