/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file
`CFSG/Quasithin/Background/A3StructureDefs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Extracted for cd-compact by Iván Sadofschi Costa and Claude (Anthropic): the declarations below are
copied unchanged into a standalone module with fewer imports.
-/
module

public import CFSG.Blueprint.Catalog

/-! VENDOR shim: the definition `CFSG.Quasithin.IsSz`, copied from AxiomMath/CFSG 965a077
(`CFSG/Quasithin/Background/A3StructureDefs.lean`, Apache-2.0). That file defines the
quasithin-background vocabulary and imports the SQTK simple-group list (native sporadic carriers,
section-rank catalogues); the Suzuki subgroup files use only `IsSz`. -/

public section

namespace CFSG.Quasithin

@[expose] def IsSz (e : ℕ) (X : Type) [Group X] : Prop := CFSG.Blueprint.SuzukiModel X 2 e

end CFSG.Quasithin
