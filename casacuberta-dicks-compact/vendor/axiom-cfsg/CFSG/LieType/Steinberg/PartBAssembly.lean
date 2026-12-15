/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/PartBAssembly.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.FullStandardCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.RootSystem.Form
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.OfCartan
public import CFSG.LieType.Steinberg.PartB
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.Statement
public import CFSG.LieType.Universal.RootData
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic

public noncomputable section

namespace CFSG.LieType.Steinberg

open CFSG.LieType.Universal

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

section CommOrder

variable (Φ : RootSystem ι)

omit [Fintype ι] [DecidableEq ι] in
private theorem zsmul_ne_zero' {γ : ι → ℤ} (hγ : γ ≠ 0) {c : ℤ} (hc : c ≠ 0) : c • γ ≠ 0 :=
  fun h => (smul_eq_zero.1 h).elim hc hγ

theorem expPairs_finite (hred : ∀ γ ∈ Φ.roots, ∀ δ ∈ Φ.roots, γ ≠ 2 • δ) {α β : ι → ℤ}
    (hα : α ∈ Φ.roots) (hβ : β ∈ Φ.roots) (hαβ : α + β ≠ 0) : (expPairs Φ α β).Finite := by
  have hα0 : α ≠ 0 := fun h => Φ.zero_notMem (h ▸ hα)
  by_cases hli : LinIndepPair α β
  · refine (Φ.finite_roots.preimage (f := fun p : ℕ × ℕ => p.1 • α + p.2 • β) ?_).subset
      fun p hp => hp.2.2
    intro p _ q _ hpq
    have h := hli ((p.1 : ℤ) - q.1) ((p.2 : ℤ) - q.2) (by
      simp only at hpq
      rw [sub_smul, sub_smul, natCast_zsmul, natCast_zsmul, natCast_zsmul, natCast_zsmul]
      rw [show p.1 • α - q.1 • α + (p.2 • β - q.2 • β) =
        (p.1 • α + p.2 • β) - (q.1 • α + q.2 • β) by abel, hpq, sub_self])
    exact Prod.ext (by omega) (by omega)
  · have hneg : -α ∈ Φ.roots := Φ.neg_mem α hα
    have hnegβ : -β ∈ Φ.roots := Φ.neg_mem β hβ
    rcases Φ.proportional α hα β hβ hli with h | h | h | h | h | h
    ·
      subst h
      refine Set.Finite.subset Set.finite_empty fun p hp => ?_
      obtain ⟨hp1, hp2, hpr⟩ := hp
      have hsum : p.1 • α + p.2 • α = (p.1 + p.2) • α := (add_nsmul α p.1 p.2).symm
      rw [hsum] at hpr
      have hli' : ¬ LinIndepPair ((p.1 + p.2) • α) α := fun hl => by
        have := hl 1 (-((p.1 + p.2 : ℕ) : ℤ)) (by
          rw [one_smul, neg_smul, natCast_zsmul, add_neg_cancel])
        exact one_ne_zero this.1
      exfalso
      set n := p.1 + p.2 with hn
      rcases Φ.proportional _ hpr α hα hli' with h' | h' | h' | h' | h' | h'
      · exact zsmul_ne_zero' hα0 (c := (n : ℤ) - 1) (by omega)
          (by linear_combination (norm := module) h')
      · exact zsmul_ne_zero' hα0 (c := (n : ℤ) + 1) (by omega)
          (by linear_combination (norm := module) h')
      · exact hred _ hpr α hα h'
      · exact zsmul_ne_zero' hα0 (c := (n : ℤ) + 2) (by omega)
          (by linear_combination (norm := module) h')
      · exact zsmul_ne_zero' hα0 (c := 2 * (n : ℤ) - 1) (by omega)
          (by linear_combination (norm := module) -h')
      · exact zsmul_ne_zero' hα0 (c := 2 * (n : ℤ) + 1) (by omega)
          (by linear_combination (norm := module) h')
    · exact absurd (by rw [h, neg_add_cancel]) hαβ
    · exact absurd h (hred α hα β hβ)
    · exact absurd (by rw [h, neg_neg]) (hred (-α) hneg β hβ)
    · exact absurd h (hred β hβ α hα)
    · exact absurd (by rw [h, neg_neg]) (hred (-β) hnegβ α hα)

theorem nonempty_commOrder (hred : ∀ γ ∈ Φ.roots, ∀ δ ∈ Φ.roots, γ ≠ 2 • δ) :
    Nonempty (CommOrder Φ) := by
  classical
  refine ⟨⟨fun α β => if h : α ∈ Φ.roots ∧ β ∈ Φ.roots ∧ α + β ≠ 0 then
    (expPairs_finite Φ hred h.1 h.2.1 h.2.2).toFinset.toList else [], fun α β => ?_,
    fun α hα β hβ hαβ p => ?_⟩⟩
  · split_ifs
    · exact Finset.nodup_toList _
    · exact List.nodup_nil
  · rw [dite_eq_left ⟨hα, hβ, hαβ⟩, Finset.mem_toList, Set.Finite.mem_toFinset]

end CommOrder

theorem nonempty_commOrder_ofCartan {I : Type} [Fintype I] [DecidableEq I] {A : Matrix I I ℤ}
    (hA : TauCeti.IsFiniteType A) {Dv : Set I} (hDv : Dv = ∅) :
    Nonempty (CommOrder (RootSystem.ofCartan hA Dv)) :=
  nonempty_commOrder _ fun _ _ δ hδ e => two_smul_notMem_roots hA hDv hδ (e ▸ ‹_›)

section Assembly

variable {K : Type*} [Group K] {D : UniversalRootDatum K} {k : Type*} [Field k]
  {x : (Fin D.rank → ℤ) → k → K}

theorem presentationB_of [Finite k] (hD : D.divisible = ∅)
    (hC : ∀ O : CommOrder (RootSystem.ofCartan D.isFiniteType D.divisible),
      ∃ C : (Fin D.rank → ℤ) → (Fin D.rank → ℤ) → ℕ × ℕ → ℤ,
        (∀ α ∈ (RootSystem.ofCartan D.isFiniteType D.divisible).roots,
          ∀ β ∈ (RootSystem.ofCartan D.isFiniteType D.divisible).roots,
            ∀ p ∈ expPairs (RootSystem.ofCartan D.isFiniteType D.divisible) α β,
              (C α β p).natAbs ∈ ({1, 2, 3} : Set ℕ)) ∧ CommutatorFormula x O C)
    (hE : ∀ (O : CommOrder (RootSystem.ofCartan D.isFiniteType D.divisible))
      (C : (Fin D.rank → ℤ) → (Fin D.rank → ℤ) → ℕ × ℕ → ℤ),
        CommutatorFormula x O C → ChevalleyExtras D k x C O)
    (hbij : Function.Bijective
      (stPi (RootSystem.ofCartan D.isFiniteType D.divisible) D.rootGroup)) :
    PresentationB (Φ := RootSystem.ofCartan D.isFiniteType D.divisible) x :=
  fun O => ⟨hC O, fun C hCf => chevPresented_bijective hD (hE O C hCf) hbij⟩

theorem redundantR2_of [Finite k] (hD : D.divisible = ∅)
    (hC : ∀ O : CommOrder (RootSystem.ofCartan D.isFiniteType D.divisible),
      ∃ C : (Fin D.rank → ℤ) → (Fin D.rank → ℤ) → ℕ × ℕ → ℤ, CommutatorFormula x O C)
    (hE : ∀ (O : CommOrder (RootSystem.ofCartan D.isFiniteType D.divisible))
      (C : (Fin D.rank → ℤ) → (Fin D.rank → ℤ) → ℕ × ℕ → ℤ),
        CommutatorFormula x O C → ChevalleyExtras D k x C O)
    (hbij : Function.Bijective
      (stPi (RootSystem.ofCartan D.isFiniteType D.divisible) D.rootGroup)) :
    RedundantR2 (RootSystem.ofCartan D.isFiniteType D.divisible) D.rootGroup := by
  obtain ⟨O⟩ := nonempty_commOrder_ofCartan D.isFiniteType hD
  obtain ⟨C, hCf⟩ := hC O
  exact redundantR2 hD (hE O C hCf) hbij

end Assembly

end CFSG.LieType.Steinberg
