/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/S4SubgroupClassification.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.SpecificGroups.Alternating

namespace CFSG
end CFSG
open CFSG

/-!
# Dihedral-Sylow subgroups of `S₄`

The image of a faithful four-point action is a subgroup of `S₄`.  A dihedral
Sylow `2`-subgroup has order at least four, so Lagrange's theorem leaves only
the orders `4`, `8`, `12`, and `24`.  The first two are `2`-groups; the latter
two are the unique index-two subgroup `A₄` and all of `S₄`.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

private local instance fact_prime_two : Fact (Nat.Prime 2) := ⟨by decide⟩

private lemma card_s4 : Nat.card (Equiv.Perm (Fin 4)) = 24 := by
  rw [Nat.card_perm]
  norm_num [Nat.card_eq_fintype_card, Fintype.card_fin, Nat.factorial]

private lemma subgroup_card_dvd_s4 (K : Subgroup (Equiv.Perm (Fin 4))) :
    Nat.card (↥K) ∣ 24 := by
  have h := Subgroup.card_dvd_of_le
    (H := K) (K := (⊤ : Subgroup (Equiv.Perm (Fin 4)))) le_top
  rw [Subgroup.card_top, card_s4] at h
  exact h

private lemma subgroup_card_cases {K : Subgroup (Equiv.Perm (Fin 4))}
    (h4 : 4 ∣ Nat.card (↥K)) (hd : Nat.card (↥K) ∣ 24) :
    Nat.card (↥K) = 4 ∨ Nat.card (↥K) = 8 ∨
      Nat.card (↥K) = 12 ∨ Nat.card (↥K) = 24 := by
  have hpos : 0 < Nat.card (↥K) := Nat.card_pos
  have hle : Nat.card (↥K) ≤ 24 := Nat.le_of_dvd (by norm_num) hd
  rcases h4 with ⟨a, ha⟩
  rcases hd with ⟨b, hb⟩
  interval_cases hc : Nat.card (↥K) <;> norm_num at ha hb ⊢ <;> omega

/-- A subgroup of `S₄` with dihedral Sylow `2`-subgroups is a `2`-group,
`A₄`, or all of `S₄`. -/
public theorem subgroup_S4_dihedral_classification
    {K : Subgroup (Equiv.Perm (Fin 4))}
    (hKd : HasDihedralSylowTwo (↥K)) :
    IsPGroup 2 (↥K) ∨ K = alternatingGroup (Fin 4) ∨ K = ⊤ := by
  let S : Sylow 2 (↥K) := Classical.choice Sylow.nonempty
  rcases hKd S with ⟨m, hm, ⟨eS⟩⟩
  have hScard : Nat.card (↥(S : Subgroup (↥K))) = 2 ^ (m + 1) := by
    rw [Nat.card_congr eS.toEquiv, DihedralGroup.nat_card]
    rw [pow_succ]
    ring
  have hSdvd : Nat.card (↥(S : Subgroup (↥K))) ∣ Nat.card (↥K) := by
    simpa only [Subgroup.card_top] using
      (Subgroup.card_dvd_of_le (H := (S : Subgroup (↥K)))
        (K := (⊤ : Subgroup (↥K))) le_top)
  have h4S : 4 ∣ Nat.card (↥(S : Subgroup (↥K))) := by
    rw [hScard]
    have hmn : 2 ≤ m + 1 := by omega
    have hpow : 2 ^ 2 ∣ 2 ^ (m + 1) := Nat.pow_dvd_pow 2 hmn
    norm_num at hpow ⊢
    exact hpow
  have h4K : 4 ∣ Nat.card (↥K) := Nat.dvd_trans h4S hSdvd
  have hcases := subgroup_card_cases h4K (subgroup_card_dvd_s4 K)
  rcases hcases with hc4 | hc8 | hc12 | hc24
  · left
    exact IsPGroup.of_card (n := 2) (by simpa using hc4)
  · left
    exact IsPGroup.of_card (n := 3) (by
      calc
        Nat.card (↥K) = 8 := hc8
        _ = 2 ^ 3 := by norm_num)
  · right; left
    have hidx : K.index = 2 := by
      have hi := Subgroup.index_mul_card K
      rw [hc12, card_s4] at hi
      omega
    exact Equiv.Perm.eq_alternatingGroup_of_index_eq_two hidx
  · right; right
    have hidx : K.index = 1 := by
      have hi := Subgroup.index_mul_card K
      rw [hc24, card_s4] at hi
      omega
    exact Subgroup.index_eq_one.mp hidx

end CFSG.GorensteinWalter
