/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection4/theorem_4_20_a.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.corollary_4_19
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.gorenstein_5_4_15
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.BaerCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Quotient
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
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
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
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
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

/-! # Theorem 4.20(a) from BG Section 4 -/

universe u

section Main

open scoped FixedPoints

private theorem CFSG.chiefFactor_isPFactor_of_solvable
    {G : Type*} [Group G] [Finite G] (hsolv : Group.IsSolvable G) (cf : ChiefFactor G) :
    ∃ p : ℕ, p.Prime ∧ cf.IsPFactor p := by
  classical
  have : Group.IsSolvable G := hsolv
  have : cf.V.Normal := cf.isChief.normal_K
  let π : G →* G ⧸ cf.V := QuotientGroup.mk' cf.V
  let Uq : Subgroup (G ⧸ cf.V) := cf.U.map π
  have hmin := chiefFactor_quotient_minimal (G := G) cf
  have hUq_min :
      Uq.Normal ∧ Uq ≠ ⊥ ∧
        (∀ K : Subgroup (G ⧸ cf.V), K.Normal → K ≤ Uq → K ≠ ⊥ → K = Uq) := by
    simpa [π, Uq] using hmin
  have : Uq.Normal := hUq_min.1
  have : IsMinimalNormal Uq := {
    minimal := by
      intro K _ hKU
      by_cases hK : K = ⊥
      · exact Or.inl hK
      · exact Or.inr (hUq_min.2.2 K inferInstance hKU hK)
  }
  have : Group.IsSolvable (G ⧸ cf.V) := by infer_instance
  have : Group.IsSolvable Uq := by infer_instance
  obtain ⟨p, hp, hUq_elem⟩ :=
    minimalNormal_solvable_exists_isElementaryAbelian (G := G ⧸ cf.V) (M := Uq)
  have : Fact p.Prime := ⟨hp⟩
  have hUq_p : IsPGroup p Uq := by
    let : IsElementaryAbelian p Uq := hUq_elem
    exact IsElementaryAbelian.isPGroup p Uq
  let : (cf.V.subgroupOf cf.U).Normal :=
    Subgroup.Normal.subgroupOf (G := G) (hH := cf.isChief.normal_K) cf.U
  let e : cf.U ⧸ cf.V.subgroupOf cf.U ≃* Uq :=
    quotientSubgroupRangeEquiv cf.U cf.V
  exact ⟨p, hp, hUq_p.of_equiv e.symm⟩

private theorem CFSG.derivedSubgroup_isNilpotent_of_groupRank_le_two
    {G : Type*} [Group G] [Finite G]
    (hsolv : Group.IsSolvable G) (hodd : Odd (Nat.card G)) (hrank : groupRank G ≤ 2) :
    Group.IsNilpotent (derivedSubgroup G) := by
  classical
  let D : Subgroup G := derivedSubgroup G
  have hD_le_fittingOfD : D ≤ fittingSubgroupOf (G := G) D := by
    have hD_le_iInf :
        D ≤ ⨅ cf : ChiefFactor G, centralizerOfChiefFactor (G := G) D cf := by
      refine le_iInf (fun cf => ?_)
      obtain ⟨p, hp, hcf_p⟩ :=
        chiefFactor_isPFactor_of_solvable (G := G) hsolv cf
      let : Fact p.Prime := ⟨hp⟩
      have hprimeRank : primeRank p (⊤ : Subgroup G) ≤ 2 := by
        have hleG : primeRank p G ≤ 2 :=
          (primeRank_le_groupRank (R := G) hp).trans hrank
        exact (primeRank_le_of_subgroup (R := G) (S := ⊤) p).trans hleG
      have hD_le_top_cent :
          D ≤ centralizerOfChiefFactor (G := G) (⊤ : Subgroup G) cf := by
        simpa [D] using
          corollary_4_19 (G := G) (p := p) hsolv hodd (⊤ : Subgroup G)
            hprimeRank cf hcf_p (by simp)
      have hD_le_D_cent : D ≤ centralizerOfChiefFactor (G := G) D cf := by
        intro x hx
        exact (mem_centralizerOfChiefFactor (H := D) (cf := cf) (g := x)).2
          ⟨hx, (mem_centralizerOfChiefFactor (H := (⊤ : Subgroup G)) (cf := cf) (g := x)).1
            (hD_le_top_cent hx) |>.2⟩
      exact hD_le_D_cent
    have hProp := (proposition_1_2 (G := G) hsolv D inferInstance).1
    have hD_le_sInf :
        D ≤ sInf (centralizerOfChiefFactor (G := G) D '' (Set.univ : Set (ChiefFactor G))) := by
      simpa [sInf_centralizerOfChiefFactor_univ_eq_iInf (G := G) (H := D)] using hD_le_iInf
    simpa [hProp] using hD_le_sInf
  have hFit_le_D : fittingSubgroupOf (G := G) D ≤ D := fittingSubgroupOf_le (G := G) D
  have hFit_eq_D : fittingSubgroupOf (G := G) D = D := le_antisymm hFit_le_D hD_le_fittingOfD
  have hFit_nil : Group.IsNilpotent (fittingSubgroupOf (G := G) D) :=
    fittingSubgroupOf_isNilpotent (G := G) D
  exact Group.nilpotent_of_mulEquiv
    (G := fittingSubgroupOf (G := G) D) (G' := D) (MulEquiv.subgroupCongr hFit_eq_D)

public theorem CFSG.theorem_4_20_a {G : Type*} [Group G] [Finite G]
    (hsolv : Group.IsSolvable G) (hodd : Odd (Nat.card G))
    (hrank : groupRank G ≤ 2 ∨ groupRank (fittingSubgroup G) ≤ 2) :
    Group.IsNilpotent (derivedSubgroup G) := by
  classical
  rcases hrank with hG | hF
  · exact derivedSubgroup_isNilpotent_of_groupRank_le_two (G := G) hsolv hodd hG
  · let D : Subgroup G := derivedSubgroup G
    let F : Subgroup G := fittingSubgroup G
    have hD_le_fittingOfD : D ≤ fittingSubgroupOf (G := G) D := by
      let S : Set (Subgroup D) := centralizerOfChiefFactorIn (G := G) D ''
        {cf : ChiefFactor G | cf.U ≤ fittingSubgroupOf (G := G) D}
      let I_res : Subgroup D := sInf S
      have hD_le_I_res_map : D ≤ I_res.map D.subtype := by
        intro x hxD
        refine ⟨⟨x, hxD⟩, ?_, rfl⟩
        change (⟨x, hxD⟩ : D) ∈ sInf S
        rw [Subgroup.mem_sInf]
        intro K hK
        rcases hK with ⟨cf, hcf_le_fitD, rfl⟩
        have hcf_le_F : cf.U ≤ F := by
          exact hcf_le_fitD.trans (fittingSubgroupOf_le_fittingSubgroup (G := G) D inferInstance)
        obtain ⟨p, hp, hcf_p⟩ :=
          chiefFactor_isPFactor_of_solvable (G := G) hsolv cf
        let : Fact p.Prime := ⟨hp⟩
        have hprimeRank : primeRank p F ≤ 2 := by
          exact (primeRank_le_groupRank (R := F) hp).trans hF
        have hD_le_top_cent :
            D ≤ centralizerOfChiefFactor (G := G) (⊤ : Subgroup G) cf := by
          simpa [D, F] using
            corollary_4_19 (G := G) (p := p) hsolv hodd F hprimeRank cf hcf_p hcf_le_F
        have hx_top_cent : x ∈ centralizerOfChiefFactor (G := G) (⊤ : Subgroup G) cf :=
          hD_le_top_cent hxD
        have hx_D_cent : x ∈ centralizerOfChiefFactor (G := G) D cf := by
          exact (mem_centralizerOfChiefFactor (H := D) (cf := cf) (g := x)).2
            ⟨hxD, (mem_centralizerOfChiefFactor (H := (⊤ : Subgroup G)) (cf := cf) (g := x)).1
              hx_top_cent |>.2⟩
        change x ∈ centralizerOfChiefFactor (G := G) D cf
        exact hx_D_cent
      have hprop := (proposition_1_2 (G := G) hsolv D inferInstance).2
      exact hD_le_I_res_map.trans_eq hprop.symm
    have hFit_le_D : fittingSubgroupOf (G := G) D ≤ D := fittingSubgroupOf_le (G := G) D
    have hFit_eq_D : fittingSubgroupOf (G := G) D = D := le_antisymm hFit_le_D hD_le_fittingOfD
    have hFit_nil : Group.IsNilpotent (fittingSubgroupOf (G := G) D) :=
      fittingSubgroupOf_isNilpotent (G := G) D
    exact Group.nilpotent_of_mulEquiv
      (G := fittingSubgroupOf (G := G) D) (G' := D) (MulEquiv.subgroupCongr hFit_eq_D)

end Main
