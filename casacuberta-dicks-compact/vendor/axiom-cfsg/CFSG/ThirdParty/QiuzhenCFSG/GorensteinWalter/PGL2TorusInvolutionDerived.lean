/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/PGL2TorusInvolutionDerived.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.MatrixGroups.PSL2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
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
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Transvection.Basic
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
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# The high-torus involution lies in the derived PSL₂ subgroup

If a cyclic subgroup of odd `PGL₂` crosses the derived subgroup of index two
and has order `2m` with `m` even, its unique involution belongs to the
derived subgroup.
-/

noncomputable section

namespace CFSG.GorensteinWalter

open Matrix
open scoped MatrixGroups

universe u

private lemma pgl2_unique_involution_cyclic
    {U : Type u} [Group U] [Finite U] [IsCyclic U] {s : U}
    (hs : s ^ 2 = 1) (hsne : s ≠ 1) :
    ∀ x : U, x ^ 2 = 1 → x ≠ 1 → x = s := by
  classical
  let : Fintype U := Fintype.ofFinite U
  let A : Finset U := Finset.univ.filter (fun a => a ^ 2 = 1)
  have hle : A.card ≤ 2 := by
    simpa [A] using
      (IsCyclic.card_pow_eq_one_le (α := U) (n := 2) (by norm_num))
  have hge : 2 ≤ A.card := by
    let B : Finset U := {1, s}
    have hBsub : B ⊆ A := by
      intro a ha
      dsimp [B] at ha
      simp only [Finset.mem_insert, Finset.mem_singleton] at ha
      rcases ha with rfl | rfl
      · simp [A]
      · simp [A, hs]
    have hBcard : B.card = 2 := by
      dsimp [B]
      rw [Finset.card_eq_two]
      exact ⟨1, s, Ne.symm hsne, rfl⟩
    rw [← hBcard]
    exact Finset.card_le_card hBsub
  have hcard : A.card = 2 := le_antisymm hle hge
  intro x hx hxne
  by_contra hxs
  have hdistinct : ({1, s, x} : Finset U).card = 3 := by
    rw [Finset.card_eq_three]
    exact ⟨1, s, x, Ne.symm hsne, hxne.symm, Ne.symm hxs, rfl⟩
  have hsub : ({1, s, x} : Finset U) ⊆ A := by
    intro a ha
    simp only [Finset.mem_insert, Finset.mem_singleton] at ha
    rcases ha with rfl | rfl | rfl
    · simp [A]
    · simp [A, hs]
    · simp [A, hx]
  have hle3 : 3 ≤ A.card := by
    rw [← hdistinct]
    exact Finset.card_le_card hsub
  omega

public lemma pgl2_unique_involution_of_cyclic_subgroup
    {G : Type u} [Group G] [Finite G] (U : Subgroup G) (hUcyc : IsCyclic U)
    {s : G} (hsU : s ∈ U) (hssq : s * s = 1) (hsne : s ≠ 1)
    {x : G} (hxU : x ∈ U) (hxsq : x * x = 1) (hxne : x ≠ 1) : x = s := by
  let sU : U := ⟨s, hsU⟩
  let xU : U := ⟨x, hxU⟩
  have hsU2 : sU ^ 2 = 1 := by
    apply Subtype.ext
    simpa [pow_two] using hssq
  have hsUne : sU ≠ 1 := by
    intro h
    exact hsne (congrArg Subtype.val h)
  have hxU2 : xU ^ 2 = 1 := by
    apply Subtype.ext
    simpa [pow_two] using hxsq
  have hxUne : xU ≠ 1 := by
    intro h
    exact hxne (congrArg Subtype.val h)
  have hEq : xU = sU :=
    pgl2_unique_involution_cyclic hsU2 hsUne xU hxU2 hxUne
  exact congrArg Subtype.val hEq

/-- Let `J = PGL₂(K)'` have index two.  If a cyclic torus `U` crosses `J`,
has order `2m` with `m` even, and `s` is its nontrivial involution, then
`s ∈ J`. -/
public theorem pgl2_torus_involution_mem_commutator
    {K : Type u} [Field K] [Finite K]
    (hJindex : (commutator (PGL2 K)).index = 2)
    (U : Subgroup (PGL2 K)) (hUcyc : IsCyclic U)
    {s : PGL2 K} (hsU : s ∈ U) (hssq : s * s = 1) (hsne : s ≠ 1)
    {m : ℕ} (hUcard : Nat.card U = 2 * m) (hmeven : Even m)
    (hUJ : ¬ U ≤ commutator (PGL2 K)) :
    s ∈ commutator (PGL2 K) := by
  classical
  let : Finite (PGL2 K) :=
    Finite.of_surjective Matrix.ProjGenLinGroup.mk
      Matrix.ProjGenLinGroup.mk_surjective
  let : IsCyclic U := hUcyc
  let J : Subgroup (PGL2 K) := commutator (PGL2 K)
  let UJ : Subgroup (PGL2 K) := U ⊓ J
  let UJU : Subgroup U := UJ.subgroupOf U
  have hUJ' : ∃ a : PGL2 K, a ∈ U ∧ a ∉ J := by
    by_contra h
    apply hUJ
    intro x hx
    by_contra hxJ
    exact h ⟨x, hx, hxJ⟩
  rcases hUJ' with ⟨a, haU, haJ⟩
  have hUJUindex : UJU.index = 2 := by
    rw [Subgroup.index_eq_two_iff_exists_notMem_and]
    refine ⟨⟨a, haU⟩, ?_, ?_⟩
    · intro h
      exact haJ (Subgroup.mem_subgroupOf.mp h).2
    · intro b
      by_cases hb : (b : PGL2 K) ∈ J
      · right
        exact Subgroup.mem_subgroupOf.mpr ⟨b.2, hb⟩
      · left
        apply Subgroup.mem_subgroupOf.mpr
        have hiff := Subgroup.mul_mem_iff_of_index_two hJindex
          (a := (b : PGL2 K)) (b := a)
        exact ⟨U.mul_mem b.2 haU,
          hiff.mpr ⟨fun hbJ => False.elim (hb hbJ),
            fun haJmem => False.elim (haJ haJmem)⟩⟩
  have hUJUcard : Nat.card UJU = Nat.card UJ := by
    let e : UJU ≃ UJ :=
      { toFun := fun x => ⟨(x : PGL2 K), Subgroup.mem_subgroupOf.mp x.2⟩
        invFun := fun y => ⟨⟨(y : PGL2 K), y.2.1⟩,
          Subgroup.mem_subgroupOf.mpr y.2⟩
        left_inv := by intro x; rfl
        right_inv := by intro y; rfl }
    exact Nat.card_congr e
  have hUJcard : Nat.card UJ = m := by
    have hmul := UJU.card_mul_index
    rw [hUJUindex, hUJUcard, hUcard] at hmul
    omega
  have h2dvd : 2 ∣ Nat.card UJ := by
    rw [hUJcard]
    exact even_iff_two_dvd.mp hmeven
  let : Fintype UJ := Fintype.ofFinite UJ
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨x, hxord⟩ := exists_prime_orderOf_dvd_card (G := UJ) (p := 2)
    (by simpa [Nat.card_eq_fintype_card] using h2dvd)
  let xG : PGL2 K := (x : UJ)
  have hxUJ : xG ∈ UJ := x.2
  have hxU : xG ∈ U := (inf_le_left : UJ ≤ U) hxUJ
  have hxJ : xG ∈ J := (inf_le_right : UJ ≤ J) hxUJ
  have hxpow : xG * xG = 1 := by
    have hxpow' : (x : UJ) ^ 2 = 1 := by
      have h := pow_orderOf_eq_one x
      rwa [hxord] at h
    simpa [xG, pow_two] using congrArg Subtype.val hxpow'
  have hxne : xG ≠ 1 := by
    intro hx1
    have hx1' : x = 1 := by
      apply Subtype.ext
      exact hx1
    have : (1 : ℕ) = 2 := by simp [hx1'] at hxord
    norm_num at this
  have hxeq : xG = s :=
    pgl2_unique_involution_of_cyclic_subgroup U hUcyc hsU hssq hsne
      hxU hxpow hxne
  rw [← hxeq]
  exact hxJ

end CFSG.GorensteinWalter
