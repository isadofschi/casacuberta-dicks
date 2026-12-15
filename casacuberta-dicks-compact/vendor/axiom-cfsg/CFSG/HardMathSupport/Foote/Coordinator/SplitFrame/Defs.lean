/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/HardMathSupport/Foote/Coordinator/SplitFrame/Defs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRoots
public import Mathlib

public section

namespace CFSG.HardMathSupport.Foote.Coordinator.SplitFrame

open CFSG.Blueprint CFSG.Blueprint.Chevalley


@[expose] def cosetRoots (τ : Tag) (k : Fin τ.rank) (n : ℕ) : Set (Fin τ.rank → ℤ) :=
  {α | IsRoot τ α ∧ (n : ℤ) ∣ α k}

@[expose] def FrameClosing (τ : Tag) (K : Type) [Field K] (S : Set (Fin τ.rank → ℤ)) : Prop :=
  ∀ H : Subgroup (ModGL τ K), H ≤ adjointGroup τ K → rootSpan τ K S ≤ H →
    ¬ H ≤ Subgroup.normalizer (rootSpan τ K S : Set (ModGL τ K)) → H = adjointGroup τ K

@[expose] def FrameNormalizerSolvable (τ : Tag) (K : Type) [Field K]
    (S : Set (Fin τ.rank → ℤ)) : Prop :=
  ∀ P : Subgroup (ModGL τ K), P ≤ adjointGroup τ K →
    P ≤ Subgroup.normalizer (rootSpan τ K S : Set (ModGL τ K)) →
    Group.IsSolvable ↥(P ⊓ rootSpan τ K S) → Group.IsSolvable ↥P

end CFSG.HardMathSupport.Foote.Coordinator.SplitFrame
