/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/Glauberman/StepIVConjugateSylowCentralizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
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
public import Mathlib.Algebra.Group.Equiv.TypeTags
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
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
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

open scoped Pointwise

namespace CFSG.Glauberman

universe u

set_option backward.isDefEq.respectTransparency false in
/-- The Sylow-conjugation core of step (IV) in Glauberman's Theorems 5.1 and 5.2.
For a `p`-subgroup `W ≤ S`, one can conjugate `W` to a subgroup `V ≤ S` whose
centralizer in `S` is a Sylow `p`-subgroup of its ambient centralizer.  The chosen
conjugator is returned together with the exact identity `V^x = W`, which is the
form needed to apply a special case twice, to `x` and to `xg`. -/
public theorem exists_conjugate_with_sylow_centralizer
    {p : ℕ} [Fact p.Prime] {G : Type u} [Group G] [Finite G]
    (S : Sylow p G) (W : Subgroup G) (hWp : IsPGroup p W)
    (_hWleS : W ≤ (S : Subgroup G)) :
    ∃ x : G, ∃ V : Subgroup G,
      V = conjSubgroup x⁻¹ W ∧
      V ≤ (S : Subgroup G) ∧
      IsPGroup p V ∧
      conjSubgroup x V = W ∧
      ∃ P : Sylow p ↥(Subgroup.centralizer (V : Set G)),
        (P : Subgroup ↥(Subgroup.centralizer (V : Set G))).map
            (Subgroup.centralizer (V : Set G)).subtype =
          Subgroup.centralizer (V : Set G) ⊓ (S : Subgroup G) := by
  classical
  let N : Subgroup G := Subgroup.normalizer (W : Set G)
  have hW_le_N : W ≤ N := Subgroup.le_normalizer
  let W' : Subgroup ↥N := W.subgroupOf N
  have hW'p : IsPGroup p W' :=
    hWp.of_equiv (Subgroup.subgroupOfEquivOfLe (H := W) (K := N) hW_le_N).symm
  obtain ⟨T, hW'_le_T⟩ := IsPGroup.exists_le_sylow (G := ↥N) (p := p) hW'p
  let T₁ : Subgroup G := T.map N.subtype
  have hT₁p : IsPGroup p T₁ := IsPGroup.map (H := T) T.isPGroup N.subtype
  obtain ⟨S₁, hT₁_le_S₁⟩ := IsPGroup.exists_le_sylow (G := G) (p := p) hT₁p
  obtain ⟨y, hy⟩ := MulAction.exists_smul_eq G S S₁
  let x : G := (y : G)⁻¹
  have hS1 : conjSubgroup x (S : Subgroup G) = (S₁ : Subgroup G) := by
    have hy' : (S : Subgroup G).map (MulAut.conj y).toMonoidHom = (S₁ : Subgroup G) := by
      simpa [sylow_smul_subgroup_eq_map_conj] using
        congrArg (fun Q : Sylow p G => (Q : Subgroup G)) hy
    simpa [x, conjSubgroup] using hy'
  let V : Subgroup G := conjSubgroup x⁻¹ W
  have hV : V = W.map (MulAut.conj x).toMonoidHom := by
    simp [V, conjSubgroup]
  have hV_le_S : V ≤ (S : Subgroup G) := by
    intro v hv
    rw [hV] at hv
    rcases Subgroup.mem_map.mp hv with ⟨w, hw, rfl⟩
    have hw' : w ∈ (conjSubgroup x (S : Subgroup G) : Set G) := by
      have hwT : w ∈ T₁ := by
        exact Subgroup.mem_map.mpr ⟨⟨w, hW_le_N hw⟩,
          hW'_le_T (Subgroup.mem_subgroupOf.mpr hw), rfl⟩
      rw [hS1]
      exact hT₁_le_S₁ hwT
    rcases Subgroup.mem_map.mp hw' with ⟨s, hs, rfl⟩
    simpa [MulAut.conj_apply, mul_assoc] using hs
  have hVp : IsPGroup p V := by
    rw [hV]
    exact IsPGroup.map (H := W) hWp (MulAut.conj x).toMonoidHom
  have hVx : conjSubgroup x V = W := by
    change conjSubgroup x (conjSubgroup x⁻¹ W) = W
    rw [conjSubgroup_comp, inv_mul_cancel]
    ext w
    simp [conjSubgroup]
  refine ⟨x, V, rfl, hV_le_S, hVp, hVx, ?_⟩
  let NV : Subgroup G := Subgroup.normalizer (V : Set G)
  have hNV : N.map (MulAut.conj x).toMonoidHom = NV := by
    change N.map (MulAut.conj x).toMonoidHom =
      Subgroup.normalizer (conjSubgroup x⁻¹ W : Set G)
    rw [normalizer_conjSubgroup]
    simp [conjSubgroup, N]
  have hN_S1 : ((S₁ : Subgroup G) ⊓ N) = T₁ := by
    have hT1_le : T₁ ≤ (S₁ : Subgroup G) ⊓ N := by
      refine le_inf hT₁_le_S₁ ?_
      intro t ht
      rcases Subgroup.mem_map.mp ht with ⟨n, hn, rfl⟩
      exact n.2
    have hQp : IsPGroup p (((S₁ : Subgroup G) ⊓ N).subgroupOf N) := by
      have hS1p : IsPGroup p (↥((S₁ : Subgroup G) ⊓ N)) :=
        S₁.isPGroup.to_inf_left
      exact hS1p.of_equiv (Subgroup.subgroupOfEquivOfLe
        (H := (S₁ : Subgroup G) ⊓ N) (K := N) inf_le_right).symm
    have hT_subgroupOf : T ≤ ((S₁ : Subgroup G) ⊓ N).subgroupOf N := by
      intro t ht
      exact Subgroup.mem_subgroupOf.mpr
        (hT1_le (Subgroup.mem_map.mpr ⟨t, ht, rfl⟩))
    have hQ_eq_T : ((S₁ : Subgroup G) ⊓ N).subgroupOf N = T :=
      T.maximal_isPGroup.eq_of_ge hQp hT_subgroupOf
    have h := congrArg (fun Q : Subgroup ↥N => Q.map N.subtype) hQ_eq_T
    simpa [T₁] using h
  let e : ↥N ≃* ↥NV :=
    (MulEquiv.subgroupMap (MulAut.conj x) N).trans (MulEquiv.subgroupCongr hNV)
  let NSV : Sylow p ↥NV :=
    Sylow.mapSurjective (f := e.toMonoidHom) (hf := e.surjective) T
  have hNSV_map : (NSV : Subgroup ↥NV).map NV.subtype =
      (S : Subgroup G) ⊓ NV := by
    have h1 : (NSV : Subgroup ↥NV).map NV.subtype =
        T₁.map (MulAut.conj x).toMonoidHom := by
      simp [NSV, T₁, Sylow.coe_mapSurjective, Subgroup.map_map]
      apply congrArg (fun f : ↥N →* G => T.map f)
      ext t
      simp [e, MulAut.conj_apply]
    have h2 : (S : Subgroup G) ⊓ NV =
        T₁.map (MulAut.conj x).toMonoidHom := by
      rw [← hNV]
      have h3 : ((S₁ : Subgroup G) ⊓ N).map (MulAut.conj x).toMonoidHom =
          (S : Subgroup G) ⊓ N.map (MulAut.conj x).toMonoidHom := by
        rw [Subgroup.map_inf (H := (S₁ : Subgroup G)) (K := N)
          (f := (MulAut.conj x).toMonoidHom) (MulAut.conj x).injective]
        congr 1
        rw [← hS1]
        simp [conjSubgroup]
        rw [Subgroup.map_map]
        ext u
        simp [MulAut.conj_apply, mul_assoc]
      rw [← h3, hN_S1]
    exact h1.trans h2.symm
  let C : Subgroup G := Subgroup.centralizer (V : Set G)
  let C' : Subgroup ↥NV := C.subgroupOf NV
  have hC_le_NV : C ≤ NV := Subgroup.centralizer_le_normalizer (V : Set G)
  have : C'.Normal := Subgroup.normal_subgroupOf_centralizer_normalizer (V : Set G)
  obtain ⟨P₀, hP₀⟩ := sylow_inf_normal (G := ↥NV) (p := p) (S := NSV) (N := C')
  let e₁ : ↥C ≃* ↥C' :=
    (Subgroup.subgroupOfEquivOfLe (H := C) (K := NV) hC_le_NV).symm
  let P : Sylow p ↥C :=
    Sylow.mapSurjective (f := e₁.symm.toMonoidHom) (hf := e₁.symm.surjective) P₀
  refine ⟨P, ?_⟩
  have hP_coe : (P : Subgroup ↥C) = P₀.map e₁.symm.toMonoidHom := by
    simp [P]
  calc
    (P : Subgroup ↥C).map C.subtype
        = (P₀.map e₁.symm.toMonoidHom).map C.subtype := by rw [hP_coe]
    _ = P₀.map (C.subtype.comp e₁.symm.toMonoidHom) := by rw [Subgroup.map_map]
    _ = P₀.map (NV.subtype.comp C'.subtype) := by
          apply congrArg (fun f : ↥C' →* G => P₀.map f)
          rfl
    _ = (P₀.map C'.subtype).map NV.subtype := by rw [Subgroup.map_map]
    _ = (NSV : Subgroup ↥NV).map NV.subtype ⊓ C'.map NV.subtype := by
          rw [hP₀]
          rw [Subgroup.map_subgroupOf_eq_of_le
            (H := (NSV : Subgroup ↥NV) ⊓ C') (K := C') inf_le_right]
          rw [Subgroup.map_inf (H := (NSV : Subgroup ↥NV)) (K := C')
            (f := NV.subtype) NV.subtype_injective]
    _ = (S : Subgroup G) ⊓ NV ⊓ C := by
          rw [hNSV_map, map_subgroupOf_eq_of_le' hC_le_NV]
    _ = C ⊓ (S : Subgroup G) := by
          rw [inf_assoc, inf_eq_right.2 hC_le_NV, inf_comm]

end CFSG.Glauberman
