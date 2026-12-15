/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeEvenClassification/CoprimeCocycles.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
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

namespace CFSG.RankThreeEvenClassification.Helpers

universe u v

theorem coprime_cocycle_has_fixed_point {actor : Type u} {acted : Type v}
    [Group actor] [Finite actor] [CommGroup acted] [Finite acted]
    [MulDistribMulAction actor acted]
    (cocycle : actor → acted)
    (hcocycle : ∀ first second : actor,
      cocycle (first * second) = cocycle first * (first • cocycle second))
    (hcoprime : (Nat.card acted).Coprime (Nat.card actor)) :
    ∃ fixed : acted, ∀ member : actor, cocycle member * (member • fixed) = fixed := by
  classical
  let : Fintype actor := Fintype.ofFinite _
  let total : acted := ∏ member : actor, cocycle member
  have hproduct : ∀ member : actor,
      total = cocycle member ^ Nat.card actor * (member • total) := by
    intro member
    have hpermute : (∏ other : actor, cocycle (member * other)) = total := by
      exact Fintype.prod_equiv (Equiv.mulLeft member) _ _ (fun _ => rfl)
    calc
      total = ∏ other : actor, cocycle (member * other) := hpermute.symm
      _ = cocycle member ^ Nat.card actor * (member • total) := by
        simp only [hcocycle, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ]
        rw [← Nat.card_eq_fintype_card, ← Finset.smul_prod']
  obtain ⟨fixed, hfixed⟩ := hcoprime.pow_left_bijective.surjective total
  refine ⟨fixed, ?_⟩
  intro member
  apply hcoprime.pow_left_bijective.injective
  change (cocycle member * (member • fixed)) ^ Nat.card actor = fixed ^ Nat.card actor
  change fixed ^ Nat.card actor = total at hfixed
  rw [mul_pow, ← smul_pow', hfixed]
  exact (hproduct member).symm

end CFSG.RankThreeEvenClassification.Helpers
