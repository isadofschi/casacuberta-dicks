/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/GraphFixedBorelCoreCenter.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedBorelSelfNormalizer
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootBruhat
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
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
public import Mathlib.GroupTheory.DoubleCoset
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

variable {t : TwistTag} {K : Type} [Field K] {σ : K →+* K}

theorem graphFixedRootTorus_inf_graphFixedPosUnipotent :
    graphFixedRootTorus t K σ ⊓ graphFixedPosUnipotent t K σ = ⊥ := by
  refine eq_bot_iff.2 fun x hx => ?_
  obtain ⟨hxH, hxU⟩ := Subgroup.mem_inf.1 hx
  have h := (triangular_borel_structure.{0, 0} t.tag K).2.2.2.1
  rw [← h]
  exact Subgroup.mem_inf.2 ⟨(Subgroup.mem_inf.1 (Subgroup.mem_inf.1 hxH).1).1,
    (Subgroup.mem_inf.1 hxU).1⟩

theorem graphFixedRootTorus_inf_graphFixedNegUnipotent :
    graphFixedRootTorus t K σ ⊓ graphFixedNegUnipotent t K σ = ⊥ :=
  eq_bot_iff.2 fun x hx => by
    rw [← graphFixedRootBorel_inf_graphFixedNegUnipotent (t := t) (K := K) (σ := σ)]
    exact Subgroup.mem_inf.2 ⟨graphFixedRootTorus_le_graphFixedRootBorel (Subgroup.mem_inf.1 hx).1,
      (Subgroup.mem_inf.1 hx).2⟩

theorem graphFixedRootTorus_le_normalizer_graphFixedPosUnipotent :
    graphFixedRootTorus t K σ ≤
      Subgroup.normalizer (graphFixedPosUnipotent t K σ : Set (ModGL t.tag K)) :=
  graphFixedRootTorus_le_graphFixedRootBorel.trans
    ((Subgroup.normal_subgroupOf_iff_le_normalizer graphFixedPosUnipotent_le_graphFixedRootBorel).1
      graphFixedPosUnipotent_subgroupOf_graphFixedRootBorel_normal)

theorem mem_graphFixedRootTorus_of_mem_normalCore
    {x : graphFixedRootGroup t K σ}
    (hx : x ∈ ((graphFixedRootBorel t K σ).subgroupOf (graphFixedRootGroup t K σ)).normalCore) :
    (x : ModGL t.tag K) ∈ graphFixedRootTorus t K σ := by
  obtain ⟨w₀, hmax⟩ := Finite.exists_max (coxeterSystem t.tag).length
  have hw₀ := mem_relWeylTwist_of_forall_length_le hmax
  set n := canonicalRep (coxeterSystem t.tag) K w₀
  have hnC : n ∈ graphFixedRootGroup t K σ := canonicalRep_mem_graphFixedRootGroup hw₀
  have h1 : (x : ModGL t.tag K) ∈ graphFixedRootBorel t K σ := by
    have := hx 1
    rw [one_mul, inv_one, mul_one] at this
    exact this
  have h2 : (x : ModGL t.tag K) ∈ (graphFixedRootBorel t K σ).map
      (MulAut.conj n).toMonoidHom := by
    have := hx ⟨n⁻¹, inv_mem hnC⟩
    rw [Subgroup.mem_subgroupOf] at this
    refine ⟨n⁻¹ * x * n, ?_, ?_⟩
    · simpa using this
    · simp [MulAut.conj_apply, mul_assoc]
  rw [← graphFixedRootBorel_inf_map_conj hmax]
  exact Subgroup.mem_inf.2 ⟨h1, h2⟩

theorem commute_of_mem_graphFixed_normalCore
    {x : graphFixedRootGroup t K σ}
    (hx : x ∈ ((graphFixedRootBorel t K σ).subgroupOf (graphFixedRootGroup t K σ)).normalCore)
    {S : Subgroup (ModGL t.tag K)} (hS : graphFixedRootTorus t K σ ⊓ S = ⊥)
    (hSn : graphFixedRootTorus t K σ ≤ Subgroup.normalizer (S : Set (ModGL t.tag K)))
    {g : graphFixedRootGroup t K σ} (hg : (g : ModGL t.tag K) ∈ S) : g * x = x * g := by
  set Core := ((graphFixedRootBorel t K σ).subgroupOf (graphFixedRootGroup t K σ)).normalCore
  have hk : x * g * x⁻¹ * g⁻¹ ∈ Core := by
    have h' : g * x⁻¹ * g⁻¹ ∈ Core := (Subgroup.normalCore_normal _).conj_mem _ (inv_mem hx) g
    have := mul_mem hx h'
    simpa [mul_assoc] using this
  have hH := mem_graphFixedRootTorus_of_mem_normalCore hk
  have hxH := mem_graphFixedRootTorus_of_mem_normalCore hx
  have hconj : (x : ModGL t.tag K) * g * (x : ModGL t.tag K)⁻¹ ∈ S :=
    (Subgroup.mem_normalizer_iff.1 (hSn hxH) g).1 hg
  have hkS : ((x * g * x⁻¹ * g⁻¹ : graphFixedRootGroup t K σ) : ModGL t.tag K) ∈ S := by
    simp only [Subgroup.coe_mul, Subgroup.coe_inv]
    exact mul_mem hconj (inv_mem hg)
  have hk1 := Subgroup.mem_inf.2 ⟨hH, hkS⟩
  rw [hS, Subgroup.mem_bot] at hk1
  have hk1' : x * g * x⁻¹ * g⁻¹ = 1 := Subtype.ext hk1
  rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at hk1'
  exact hk1'.symm

theorem fixed_Borel_core_center
    (t : TwistTag) (K : Type) [Field K] (σ : K ≃+* K) :
    ((graphFixedRootBorel t K σ.toRingHom).subgroupOf
        (graphFixedRootGroup t K σ.toRingHom)).normalCore =
      Subgroup.center (graphFixedRootGroup t K σ.toRingHom) ∧
    (MulAction.toPermHom (graphFixedRootGroup t K σ.toRingHom)
        (graphFixedRootGroup t K σ.toRingHom ⧸ (graphFixedRootBorel t K σ.toRingHom).subgroupOf
          (graphFixedRootGroup t K σ.toRingHom))).ker =
      Subgroup.center (graphFixedRootGroup t K σ.toRingHom) := by
  set C := graphFixedRootGroup t K σ.toRingHom
  set B := graphFixedRootBorel t K σ.toRingHom
  have hcore : (B.subgroupOf C).normalCore = Subgroup.center C := by
    refine le_antisymm (fun x hx => ?_) ?_
    · refine Subgroup.mem_center_iff.2 fun g => ?_
      let Z : Subgroup (ModGL t.tag K) := Subgroup.centralizer {(x : ModGL t.tag K)}
      have hcomm : ∀ S : Subgroup (ModGL t.tag K), S ≤ C →
          graphFixedRootTorus t K σ.toRingHom ⊓ S = ⊥ →
          graphFixedRootTorus t K σ.toRingHom ≤ Subgroup.normalizer (S : Set (ModGL t.tag K)) →
            S ≤ Z := by
        intro S hSC hS hSn u hu y hy
        rw [Set.mem_singleton_iff] at hy
        subst hy
        exact (congrArg Subtype.val
          (commute_of_mem_graphFixed_normalCore hx hS hSn (g := ⟨u, hSC hu⟩) hu)).symm
      have hle : C ≤ Z := sup_le
        (hcomm _ (graphFixedPosUnipotent_le_graphFixedRootGroup t K σ.toRingHom)
          graphFixedRootTorus_inf_graphFixedPosUnipotent
          graphFixedRootTorus_le_normalizer_graphFixedPosUnipotent)
        (hcomm _ (graphFixedNegUnipotent_le_graphFixedRootGroup t K σ.toRingHom)
          graphFixedRootTorus_inf_graphFixedNegUnipotent
          graphFixedRootTorus_le_normalizer_graphFixedNegUnipotent)
      have hg := hle g.2 (x : ModGL t.tag K) rfl
      exact Subtype.ext hg.symm
    · refine Subgroup.normal_le_normalCore.2 fun z hz => ?_
      rw [Subgroup.mem_subgroupOf]
      have hBC : B ≤ C := graphFixedRootBorel_le t K σ.toRingHom
      have hzN : (z : ModGL t.tag K) ∈
          C ⊓ Subgroup.normalizer (B : Set (ModGL t.tag K)) := by
        refine Subgroup.mem_inf.2 ⟨z.2, Subgroup.mem_normalizer_iff.2 fun b => ?_⟩
        constructor
        · intro hb
          have hc := Subgroup.mem_center_iff.1 hz ⟨b, hBC hb⟩
          have hc' : (z : ModGL t.tag K) * b = b * z := (congrArg Subtype.val hc).symm
          rw [hc', mul_inv_cancel_right]
          exact hb
        · intro hb
          have hb' : b ∈ C := by
            have h2 := mul_mem (mul_mem (inv_mem z.2) (hBC hb)) z.2
            simpa [mul_assoc] using h2
          have hc := Subgroup.mem_center_iff.1 hz ⟨b, hb'⟩
          have hc' : (z : ModGL t.tag K) * b = b * z := (congrArg Subtype.val hc).symm
          rw [hc', mul_inv_cancel_right] at hb
          exact hb
      rw [graphFixedRootGroup_inf_normalizer_graphFixedRootBorel σ.surjective] at hzN
      exact hzN
  exact ⟨hcore, by rw [← Subgroup.normalCore_eq_ker, hcore]⟩

end CFSG.LieType.Chevalley
