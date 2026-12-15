/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Open/GlaubermanZJCharacteristicMilestoneDefs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Open.LocalVocabulary
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic

public section

namespace CFSG.Open
open CFSG.Open

@[expose] def StatedConjActionPCore (p : ℕ) {G : Type*} [Group G] (P : Subgroup G) [P.Normal] :
    Subgroup G :=
  (pCore p (G ⧸ Subgroup.centralizer (P : Set G))).comap (QuotientGroup.mk' _)

@[expose] def StatedConjPStable (p : ℕ) {G : Type*} [Group G] (P : Subgroup G) [P.Normal] : Prop :=
  ∀ x : G,
    (∀ u ∈ P, (u⁻¹ * x⁻¹ * u * x)⁻¹ * x⁻¹ * (u⁻¹ * x⁻¹ * u * x) * x = 1) →
      x ∈ StatedConjActionPCore p P

end CFSG.Open
