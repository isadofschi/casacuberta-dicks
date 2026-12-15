/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/GraphFixedSingletonsDerived.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyUnits
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.A2Commutator
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedOrbitParametrization
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.SingleEdgePerfect
public import CFSG.LieType.Chevalley.TwistMap
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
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
public import Mathlib.Data.Fintype.Card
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
public import Mathlib.GroupTheory.Perm.List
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

open CFSG.Blueprint CFSG.Blueprint.Chevalley
open scoped commutatorElement

variable {t : TwistTag} {K : Type} [Field K] {σ : K →+* K}

theorem xUnit_mem_graphFixedPosUnipotent
    {j : Fin t.tag.rank} (hj : t.perm j = j) {c : K}
    (hc : σ c = c) : xUnit t.tag K j c ∈ graphFixedPosUnipotent t K σ := by
  refine Subgroup.mem_inf.2 ⟨?_, xUnit_mem_adjointGroup j c, ?_⟩
  · rw [← pinnedX_single]
    exact le_iSup₂_of_le (f := fun α (_ : IsRoot t.tag α ∧ 0 < height α) => rootSubgroup t.tag K α)
      (Pi.single j 1) ⟨isRoot_single _ j, by rw [height_single]; exact one_pos⟩ le_rfl
      (Subgroup.subset_closure ⟨c, rfl⟩)
  · change twistHom t K σ (xUnit t.tag K j c) = xUnit t.tag K j c
    rw [twistHom_xUnit, hj, hc]

theorem yUnit_mem_graphFixedNegUnipotent
    {j : Fin t.tag.rank} (hj : t.perm j = j) {c : K}
    (hc : σ c = c) : yUnit t.tag K j c ∈ graphFixedNegUnipotent t K σ := by
  refine Subgroup.mem_inf.2 ⟨?_, yUnit_mem_adjointGroup j c, ?_⟩
  · rw [← pinnedX_neg_single]
    exact le_iSup₂_of_le (f := fun α (_ : IsRoot t.tag α ∧ height α < 0) => rootSubgroup t.tag K α)
      (-Pi.single j 1) ⟨isRoot_neg_single _ j, by rw [height_neg, height_single]; omega⟩ le_rfl
      (Subgroup.subset_closure ⟨c, rfl⟩)
  · change twistHom t K σ (yUnit t.tag K j c) = yUnit t.tag K j c
    rw [twistHom_yUnit, hj, hc]

theorem weylElt_mem_graphFixedRootGroup
    {j : Fin t.tag.rank} (hj : t.perm j = j) :
    weylElt t.tag K j 1 ∈ graphFixedRootGroup t K σ := by
  have hx := graphFixedPosUnipotent_le_graphFixedRootGroup t K σ
    (xUnit_mem_graphFixedPosUnipotent (σ := σ) hj (map_one σ))
  have hy := graphFixedNegUnipotent_le_graphFixedRootGroup t K σ
    (yUnit_mem_graphFixedNegUnipotent (σ := σ) hj (by rw [map_neg, map_one]))
  rw [weylElt_eq_xUnit_mul, Units.val_one, inv_one, Units.val_one]
  exact mul_mem (mul_mem hx hy) hx

theorem conj_mem_commutator_self {G : Type*} [Group G] {H : Subgroup G} {g x : G} (hg : g ∈ H)
    (hx : x ∈ ⁅H, H⁆) : g * x * g⁻¹ ∈ ⁅H, H⁆ := by
  rw [← Subgroup.map_subtype_commutator] at hx ⊢
  obtain ⟨y, hy, rfl⟩ := hx
  exact ⟨⟨g, hg⟩ * y * ⟨g, hg⟩⁻¹, mem_commutator_of_eq_conj hy rfl, rfl⟩

theorem E6_fixed_singletons_derived
    (K : Type) [Field K] (σ : K →+* K)
    (i : Fin TwistTag.E6.tag.rank) (hi : i.val = 1 ∨ i.val = 3) (c : K) (hc : σ c = c) :
    xUnit TwistTag.E6.tag K i c ∈
        ⁅graphFixedRootGroup .E6 K σ, graphFixedRootGroup .E6 K σ⁆ ∧
      yUnit TwistTag.E6.tag K i c ∈
        ⁅graphFixedRootGroup .E6 K σ, graphFixedRootGroup .E6 K σ⁆ := by
  obtain ⟨l, hl, hli, hil, hρi⟩ : ∃ l : Fin TwistTag.E6.tag.rank, TwistTag.E6.perm l = l ∧
      TwistTag.E6.tag.cartan l i = -1 ∧ TwistTag.E6.tag.cartan i l = -1 ∧
      TwistTag.E6.perm i = i := by
    rcases hi with h | h
    · obtain rfl : i = ⟨1, by decide⟩ := Fin.ext h
      exact ⟨⟨3, by decide⟩, rfl, rfl, rfl, rfl⟩
    · obtain rfl : i = ⟨3, by decide⟩ := Fin.ext h
      exact ⟨⟨1, by decide⟩, rfl, rfl, rfl, rfl⟩
  have hn := weylElt_mem_graphFixedRootGroup (K := K) (σ := σ) hl
  have hx : ∀ d : K, σ d = d → xUnit TwistTag.E6.tag K i d ∈
      ⁅graphFixedRootGroup .E6 K σ, graphFixedRootGroup .E6 K σ⁆ := fun d hd => by
    have hcomm := Subgroup.commutator_mem_commutator
      (graphFixedPosUnipotent_le_graphFixedRootGroup _ K σ
        (xUnit_mem_graphFixedPosUnipotent (σ := σ) hl (map_one σ)))
      (graphFixedPosUnipotent_le_graphFixedRootGroup _ K σ
        (xUnit_mem_graphFixedPosUnipotent (σ := σ) hρi hd))
    rw [(a2_simple_root_commutatorElement K hli hil 1 d).1, one_mul] at hcomm
    have h := conj_mem_commutator_self (inv_mem hn) hcomm
    rwa [show (weylElt TwistTag.E6.tag K l 1)⁻¹ * (weylElt TwistTag.E6.tag K l 1 *
        xUnit TwistTag.E6.tag K i d * (weylElt TwistTag.E6.tag K l 1)⁻¹) *
          (weylElt TwistTag.E6.tag K l 1)⁻¹⁻¹ = xUnit TwistTag.E6.tag K i d by group] at h
  refine ⟨hx c hc, ?_⟩
  have h := conj_mem_commutator_self (weylElt_mem_graphFixedRootGroup (K := K) (σ := σ) hρi)
    (hx (-c) (by rw [map_neg, hc]))
  rwa [weylElt_mul_xUnit_mul_inv, neg_neg] at h

end CFSG.LieType.Chevalley
