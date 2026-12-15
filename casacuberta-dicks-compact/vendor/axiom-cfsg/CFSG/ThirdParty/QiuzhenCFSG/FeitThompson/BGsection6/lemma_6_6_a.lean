/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection6/lemma_6_6_a.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.PLengthLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.lemma_6_5_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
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
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

open scoped MatrixGroups Pointwise TensorProduct

/-! # Lemma 6.6(a) from BG Section 6 -/

public theorem CFSG.lemma_6_6_a
    {G : Type*} [Group G] [Finite G] [Group.IsSolvable G]
    {p : ℕ} [Fact p.Prime] (hpl : HasPLengthOne (p := p) G) {S : Sylow p G} :
    (S ≤ Op_p'p p G) ∧ (pPrimeCore p G ⊔ S = Op_p'p p G) ∧
      (pPrimeCore p G ⊔ Subgroup.normalizer (S : Subgroup G) = ⊤) := by
  classical
  let M : Subgroup G := pPrimeCore p G
  let L : Subgroup G := Op_p'p p G
  have hM_le_L : M ≤ L := by
    intro x hx
    change QuotientGroup.mk' M x ∈ pCore p (G ⧸ M)
    have hx1 : QuotientGroup.mk' M x = 1 :=
      (QuotientGroup.eq_one_iff (N := M) (x := x)).2 hx
    simp [hx1]
  have hS_le_pElems : (S : Subgroup G) ≤ pElementsSubgroup p G := by
    intro x hxS
    refine Subgroup.subset_closure ?_
    rcases
        (IsPGroup.iff_orderOf (p := p) (G := ↥(S : Subgroup G))).1 S.isPGroup ⟨x, hxS⟩ with
      ⟨n, hn⟩
    exact ⟨n, by simpa [Subgroup.orderOf_coe] using hn⟩
  have hS_le_L : (S : Subgroup G) ≤ L := by
    exact hS_le_pElems.trans (pElementsSubgroup_le_Op_p'p_of_hasPLengthOne (G := G) (p := p) hpl)
  have hM_sup_S_eq_L : M ⊔ S = L := by
    let Msub : Subgroup L := M.subgroupOf L
    let q : L →* L ⧸ Msub := QuotientGroup.mk' Msub
    let q0 : G →* G ⧸ M := QuotientGroup.mk' M
    let ψ0 : L →* pCore p (G ⧸ M) :=
      (q0.comp L.subtype).codRestrict (pCore p (G ⧸ M)) (by
        intro x
        exact x.property)
    have hMsub_eq_ker : Msub = ψ0.ker := by
      ext x
      change (x : G) ∈ M ↔ ψ0 x = 1
      constructor
      · intro hx
        apply Subtype.ext
        exact (QuotientGroup.eq_one_iff (N := M) (x := (x : G))).2 hx
      · intro hx
        have hx' : q0 (x : G) = 1 := congrArg Subtype.val hx
        exact (QuotientGroup.eq_one_iff (N := M) (x := (x : G))).1 hx'
    have hquot_p_aux : IsPGroup p (L ⧸ ψ0.ker) := by
      let ψ : L ⧸ ψ0.ker →* pCore p (G ⧸ M) := QuotientGroup.kerLift ψ0
      have hψinj : Function.Injective ψ := QuotientGroup.kerLift_injective ψ0
      exact IsPGroup.of_injective (hG := pCore_isPGroup (p := p) (G := G ⧸ M)) (ϕ := ψ) hψinj
    have hquot_p : IsPGroup p (L ⧸ Msub) := by
      let e : (L ⧸ Msub) ≃* (L ⧸ ψ0.ker) :=
        QuotientGroup.congr (G' := Msub) (H' := ψ0.ker) (MulEquiv.refl L) (by
          simp [hMsub_eq_ker])
      exact hquot_p_aux.of_equiv e.symm
    let Ssub : Sylow p L := S.subtype hS_le_L
    have hsup_sub : Msub ⊔ (Ssub : Subgroup L) = ⊤ := by
      have hmap_top : ((Ssub : Subgroup L).map q) = ⊤ := by
        let Qbar : Sylow p (L ⧸ Msub) :=
          Ssub.mapSurjective (f := q) (hf := QuotientGroup.mk'_surjective Msub)
        have hQbar_not_dvd :
            ¬ p ∣ ((Qbar : Subgroup (L ⧸ Msub)).index) := by
          exact Qbar.not_dvd_index
        have hQbar_index_pow :
            ∃ n : ℕ, ((Qbar : Subgroup (L ⧸ Msub)).index) = p ^ n := by
          exact hquot_p.index (Qbar : Subgroup (L ⧸ Msub))
        have hQbar_index_one : ((Qbar : Subgroup (L ⧸ Msub)).index) = 1 := by
          rcases hQbar_index_pow with ⟨n, hn⟩
          rcases n with _ | n
          · simp [hn]
          · exfalso
            apply hQbar_not_dvd
            rw [hn]
            exact dvd_pow_self p (Nat.succ_ne_zero _)
        have hQbar_top : (Qbar : Subgroup (L ⧸ Msub)) = ⊤ := by
          exact (Subgroup.index_eq_one).1 hQbar_index_one
        simpa [Qbar, q] using hQbar_top
      calc
        Msub ⊔ (Ssub : Subgroup L) = (((Ssub : Subgroup L).map q).comap q) := by
          simp [q]
        _ = ⊤ := by simp [hmap_top]
    have hsup_eq :
        (M ⊔ S).subgroupOf L = M.subgroupOf L ⊔ ((S.subtype hS_le_L : Sylow p L) : Subgroup L) := by
      simpa using
        (Subgroup.subgroupOf_sup (A := M) (A' := (S : Subgroup G)) (B := L) hM_le_L hS_le_L)
    apply le_antisymm
    · exact sup_le hM_le_L hS_le_L
    · intro x hxL
      have hxsub : (⟨x, hxL⟩ : L) ∈ (M ⊔ S).subgroupOf L := by
        rw [hsup_eq, hsup_sub]
        simp
      exact hxsub
  have hM_sup_norm_eq_top : M ⊔ Subgroup.normalizer (S : Subgroup G) = ⊤ := by
    have hFr : Subgroup.normalizer (S : Subgroup G) ⊔ L = ⊤ := by
      simpa using (Sylow.normalizer_sup_eq_top' (p := p) (N := L) S hS_le_L)
    apply top_le_iff.mp
    rw [← hFr]
    refine sup_le ?_ ?_
    · exact le_sup_right
    · rw [← hM_sup_S_eq_L]
      exact sup_le le_sup_left (le_sup_of_le_right Subgroup.le_normalizer)
  exact ⟨hS_le_L, hM_sup_S_eq_L, hM_sup_norm_eq_top⟩
