/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/LangWeylInvolutionStrong.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Nat.strong_induction_on` case `h` → `ind`.

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.LangWeylInvolutionReflections
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Pairs
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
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
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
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
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Matrix.Basic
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
public import Mathlib.GroupTheory.Subgroup.Simple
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
public import Mathlib.RingTheory.Nilpotent.Exp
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
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LieType.RootSystem RootSpace CFSG.LieType.Steinberg.Adjoint

variable {τ : Tag}

theorem exceptional_Lang_Weyl_involution_strongly_orthogonal_reflections
    (τ : Tag)
    (w : WeylGroup τ) (hw : w ^ 2 = 1) :
    ∃ βs : List (Fin τ.rank → ℤ), βs.length ≤ τ.rank ∧ (∀ β ∈ βs, IsRoot τ β) ∧
      w = (βs.map rootReflection).prod ∧
      βs.Pairwise (fun β γ => iform β γ = 0 ∧ ¬ IsRoot τ (β + γ) ∧ ¬ IsRoot τ (β - γ)) := by
  classical
  obtain ⟨c0, hc0, hinner⟩ := exists_inner_ofLattice_eq_iform τ
  have hnormsum : ∀ β γ : Fin τ.rank → ℤ, iform β γ = 0 →
      iform (β + γ) (β + γ) = iform β β + iform γ γ ∧
        iform (β - γ) (β - γ) = iform β β + iform γ γ := by
    intro β γ h0
    have h0' : iform γ β = 0 := by rw [iform_comm]; exact h0
    refine ⟨?_, ?_⟩
    · rw [iform_add_left, iform_add_right, iform_add_right, h0, h0']
      ring
    · rw [iform_sub_left, iform_sub_right, iform_sub_right, h0, h0']
      ring
  have claim : ∀ (n : ℕ) (w : WeylGroup τ), w * w = 1 → (invertedRootsOf w).ncard = n →
      ∃ βs : List (Fin τ.rank → ℤ), (∀ β ∈ βs, IsRoot τ β ∧ w • β = -β) ∧
        w = (βs.map rootReflection).prod ∧
        βs.Pairwise (fun β γ => iform β γ = 0 ∧ ¬ IsRoot τ (β + γ) ∧ ¬ IsRoot τ (β - γ)) := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro w hw2 hn
      by_cases hw1 : w = 1
      · subst hw1
        exact ⟨[], by simp, by simp, List.Pairwise.nil⟩
      obtain ⟨β₀, hβ₀, hwβ₀⟩ := exists_isRoot_smul_eq_neg_of_involution hw2 hw1
      have hfin := invertedRootsOf_finite w
      obtain ⟨β, hβmem, hβmax⟩ := Finset.exists_max_image hfin.toFinset (fun β => iform β β)
        ⟨β₀, hfin.mem_toFinset.2 ⟨hβ₀, hwβ₀⟩⟩
      obtain ⟨hβ, hwβ⟩ := hfin.mem_toFinset.1 hβmem
      have hmax : ∀ γ ∈ invertedRootsOf w, iform γ γ ≤ iform β β := fun γ hγ =>
        hβmax γ (hfin.mem_toFinset.2 hγ)
      have hww : ∀ v : Fin τ.rank → ℤ, w • (w • v) = v := fun v => by
        rw [← mul_smul, hw2, one_smul]
      have hcomm : rootReflection β * w = w * rootReflection β := by
        have e := rootReflection_smul_root w hβ
        rw [hwβ, rootReflection_neg hβ] at e
        calc rootReflection β * w = w * rootReflection β * w⁻¹ * w := by rw [← e]
          _ = w * rootReflection β := by group
      obtain ⟨w₁, hw₁⟩ : ∃ w₁, w₁ = rootReflection β * w := ⟨_, rfl⟩
      have hw₁2 : w₁ * w₁ = 1 := by
        calc w₁ * w₁ = rootReflection β * (w * rootReflection β) * w := by rw [hw₁]; group
          _ = rootReflection β * (rootReflection β * w) * w := by rw [hcomm]
          _ = (rootReflection β * rootReflection β) * (w * w) := by group
          _ = 1 := by rw [rootReflection_mul_self hβ, hw2, one_mul]
      have hsub : ∀ γ ∈ invertedRootsOf w₁, γ ∈ invertedRootsOf w ∧ iform γ β = 0 ∧ γ ≠ β :=
        fun γ hγ => by
          obtain ⟨h1, h2, h3⟩ := invertedRoots_reflection_subset_general hww hβ hwβ
            (by rw [← hw₁]; exact hγ.2)
          exact ⟨⟨hγ.1, h1⟩, h2, h3⟩
      have hlt : (invertedRootsOf w₁).ncard < n := by
        rw [← hn]
        refine Set.ncard_lt_ncard ⟨fun γ hγ => (hsub γ hγ).1, fun h => ?_⟩ hfin
        exact (hsub β (h ⟨hβ, hwβ⟩)).2.2 rfl
      obtain ⟨γs, hγs, hprod, hpair⟩ := ih _ hlt w₁ hw₁2 rfl
      have hγw : ∀ γ ∈ γs, IsRoot τ γ ∧ w • γ = -γ ∧ iform γ β = 0 := fun γ hγ => by
        obtain ⟨⟨h1, h2⟩, h3, -⟩ := hsub γ (hγs γ hγ)
        exact ⟨h1, h2, h3⟩
      refine ⟨β :: γs, ?_, ?_, ?_⟩
      · intro γ hγ
        rcases List.mem_cons.1 hγ with rfl | hγ
        · exact ⟨hβ, hwβ⟩
        · exact ⟨(hγw γ hγ).1, (hγw γ hγ).2.1⟩
      · rw [List.map_cons, List.prod_cons, ← hprod, hw₁, ← mul_assoc,
          rootReflection_mul_self hβ, one_mul]
      · refine List.Pairwise.cons (fun γ hγ => ?_) hpair
        obtain ⟨hγr, hwγ, h0⟩ := hγw γ hγ
        have h0' : iform β γ = 0 := by rw [iform_comm]; exact h0
        obtain ⟨hn1, hn2⟩ := hnormsum β γ h0'
        have hγpos := iform_self_pos_of_isRoot hγr
        refine ⟨h0', fun hr => ?_, fun hr => ?_⟩
        · have hinv : β + γ ∈ invertedRootsOf w := ⟨hr, by rw [smul_add, hwβ, hwγ, neg_add]⟩
          have := hmax _ hinv
          omega
        · have hinv : β - γ ∈ invertedRootsOf w :=
            ⟨hr, by rw [smul_sub, hwβ, hwγ, neg_sub_neg, neg_sub]⟩
          have := hmax _ hinv
          omega
  obtain ⟨βs, hβs, hprod, hpair⟩ := claim _ w (by rw [← sq]; exact hw) rfl
  have hroots : ∀ β ∈ βs, IsRoot τ β := fun β hβ => (hβs β hβ).1
  refine ⟨βs, ?_, hroots, hprod, hpair⟩
  set v : Fin βs.length → RootSpace τ := fun j => ofLattice (βs.get j) with hv
  have hli : LinearIndependent ℝ v := by
    refine linearIndependent_of_ne_zero_of_inner_eq_zero (fun j => ?_) fun i j hij => ?_
    · rw [hv]
      intro h0
      exact (hroots _ (List.get_mem _ _)).ne_zero (ofLattice_injective (h0.trans
        ofLattice_zero.symm))
    · rw [hv]
      simp only
      rw [hinner]
      have hp := List.pairwise_iff_get.1 hpair
      rcases lt_or_gt_of_ne hij with h | h
      · rw [(hp i j h).1, Int.cast_zero, mul_zero]
      · rw [iform_comm, (hp j i h).1, Int.cast_zero, mul_zero]
  have := hli.fintype_card_le_finrank
  rwa [Fintype.card_fin, Module.finrank_eq_card_basis (basis τ), Fintype.card_fin] at this

end CFSG.LieType.Chevalley
